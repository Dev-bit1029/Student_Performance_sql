
CREATE DATABASE IF NOT EXISTS StudentManagementDB;
USE StudentManagementDB;



CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender ENUM('Male', 'Female', 'Other'),
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15),
    address VARCHAR(255),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id) ON DELETE SET NULL
);


CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15),
    experience_years INT DEFAULT 0,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id) ON DELETE SET NULL
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id) ON DELETE SET NULL
);


CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);


CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);


CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5,2),
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);


INSERT INTO Departments (department_name) VALUES 
('Computer Science'), ('Information Technology'), ('Mechanical'), ('Civil');

INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) VALUES
('  Aarav Patel  ', '2003-05-14', 'Male', 'aarav@example.com', '9876543210', 'Ahmedabad', '2022-07-01', 1),
('Diya Shah', '2004-02-20', 'Female', NULL, '9876543211', 'Surat', '2023-07-01', 1),
('Rohan Mehta', '2003-11-10', 'Male', 'rohan@example.com', '9876543212', 'Vadodara', '2021-07-01', 2),
('Priya Joshi', '2004-08-05', 'Female', 'priya@example.com', '9876543213', 'Rajkot', '2023-07-01', 3),
('Kabir Verma', '2003-01-25', 'Male', 'kabir@example.com', '9876543214', 'Ahmedabad', '2022-07-01', 1);

INSERT INTO Faculty (name, email, phone_number, experience_years, department_id) VALUES
('Dr. Rajesh Kumar', 'rajesh@college.edu', '9998887771', 10, 1),
('Prof. Sneha Desai', 'sneha@college.edu', '9998887772', 6, 1),
('Prof. Vikram Rao', 'vikram@college.edu', '9998887773', 3, 2),
('Prof. Neha Trivedi', 'neha@college.edu', '9998887774', 4, 3);

INSERT INTO Courses (course_name, faculty_id) VALUES
('Database Management', 1),
('Data Structures', 2),
('Operating Systems', 3),
('Thermodynamics', NULL); -- Course with no faculty assigned

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2024-01-10'),
(1, 2, '2024-01-15'),
(2, 1, '2024-02-01'),
(3, 3, '2024-02-10'),
(4, 1, '2024-03-05');
-- Student 5 (Kabir) is not enrolled in any course

INSERT INTO Attendance (student_id, course_id, attendance_date, status) VALUES
(1, 1, '2024-03-01', 'Present'),
(1, 1, '2024-03-02', 'Present'),
(2, 1, '2024-03-01', 'Absent'),
(2, 1, '2024-03-02', 'Absent'),
(3, 3, '2024-03-01', 'Present'),
(4, 1, '2024-03-01', 'Present'),
(4, 1, '2024-03-02', 'Absent');

INSERT INTO Grades (student_id, course_id, marks_obtained, grade) VALUES
(1, 1, 95.00, 'A+'),
(1, 2, 88.00, 'A'),
(2, 1, 35.00, 'F'),
(3, 3, 78.00, 'B'),
(4, 1, 92.00, 'A+');



INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) 
VALUES ('Meet Patel', '2004-09-12', 'Male', 'meet@example.com', '9876500001', 'Gandhinagar', '2024-07-01', 1);

INSERT INTO Faculty (name, email, phone_number, experience_years, department_id) 
VALUES ('Prof. Amit Sharma', 'amit@college.edu', '9998887775', 7, 2);

INSERT INTO Courses (course_name, faculty_id) VALUES ('Computer Networks', 1);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES (6, 1, '2024-07-10');


UPDATE Students 
SET email = 'aarav.patel@newmail.com', phone_number = '9123456789' 
WHERE student_id = 1;

DELETE FROM Students WHERE student_id = 6;



SELECT s.* 
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';


SELECT s.student_id, s.name, g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
ORDER BY g.marks_obtained DESC
LIMIT 10;

SELECT s.student_id, s.name, 
       (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id)) AS attendance_percentage
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;




SELECT s.student_id, s.name, g.marks_obtained,
       (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id)) AS attendance_percentage
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name, g.marks_obtained
HAVING attendance_percentage < 50 AND g.marks_obtained < 40;

SELECT s.student_id, s.name, MAX(g.marks_obtained) AS max_marks,
       (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / NULLIF(COUNT(a.attendance_id), 0)) AS attendance_percentage
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
LEFT JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING MAX(g.marks_obtained) > 90 OR attendance_percentage = 100;


SELECT f.* 
FROM Faculty f
WHERE f.faculty_id NOT IN (
    SELECT faculty_id FROM Courses WHERE faculty_id IS NOT NULL
);



SELECT * FROM Students ORDER BY TRIM(name) ASC;


SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;


SELECT c.course_name, AVG(g.marks_obtained) AS average_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;




SELECT AVG(attendance_pct) AS overall_avg_attendance
FROM (
    SELECT student_id, 
           (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS attendance_pct
    FROM Attendance
    GROUP BY student_id
) AS student_attendance;

SELECT c.course_name, MAX(g.marks_obtained) AS highest_marks, MIN(g.marks_obtained) AS lowest_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;


SELECT f.name AS faculty_name, c.course_name
FROM Faculty f
JOIN Courses c ON f.faculty_id = c.faculty_id;


SELECT s.student_id, s.name, s.email, d.department_name
FROM Students s
INNER JOIN Departments d ON s.department_id = d.department_id;

SELECT s.student_id, s.name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;


SELECT c.course_id, c.course_name
FROM Faculty f
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id
WHERE f.faculty_id IS NULL;


SELECT s.student_id, s.name, g.marks_obtained
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
WHERE g.grade_id IS NULL
UNION
SELECT s.student_id, s.name, g.marks_obtained
FROM Students s
RIGHT JOIN Grades g ON s.student_id = g.student_id
WHERE g.grade_id IS NULL;


SELECT s.student_id, s.name, g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
WHERE g.marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);


SELECT course_name 
FROM Courses 
WHERE faculty_id IN (
    SELECT faculty_id FROM Faculty WHERE experience_years >= 5
);


SELECT student_id, name 
FROM Students 
WHERE student_id IN (
    SELECT student_id 
    FROM Attendance 
    WHERE status = 'Absent' 
    GROUP BY student_id 
    HAVING COUNT(*) > 10
);


SELECT MONTH(attendance_date) AS attendance_month, COUNT(*) AS total_records
FROM Attendance
GROUP BY MONTH(attendance_date);


SELECT student_id, name, TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;


SELECT attendance_id, student_id, DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date, status
FROM Attendance;


SELECT UPPER(name) AS faculty_name_upper FROM Faculty;

SELECT student_id, TRIM(name) AS cleaned_name FROM Students;


SELECT student_id, name, COALESCE(email, 'Email Not Provided') AS email_address
FROM Students;



SELECT s.student_id, s.name, SUM(g.marks_obtained) AS total_marks,
       RANK() OVER (ORDER BY SUM(g.marks_obtained) DESC) AS student_rank
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name;


SELECT course_id, attendance_date,
       ROUND(
           SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) OVER (PARTITION BY course_id ORDER BY attendance_date) * 100.0 /
           COUNT(*) OVER (PARTITION BY course_id ORDER BY attendance_date),
       2) AS cumulative_attendance_pct
FROM Attendance;


SELECT DATE_FORMAT(enrollment_date, '%Y-%m') AS enrollment_month,
       COUNT(*) AS monthly_enrollments,
       SUM(COUNT(*)) OVER (ORDER BY DATE_FORMAT(enrollment_date, '%Y-%m')) AS running_total
FROM Enrollments
GROUP BY DATE_FORMAT(enrollment_date, '%Y-%m');




SELECT s.student_id, s.name, g.marks_obtained,
       CASE 
           WHEN g.marks_obtained > 90 THEN 'Excellent'
           WHEN g.marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM Students s
JOIN Grades g ON s.student_id = g.student_id;


SELECT s.student_id, s.name,
       ROUND(SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id), 2) AS attendance_pct,
       CASE 
           WHEN (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id)) > 80 THEN 'Regular'
           WHEN (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id)) BETWEEN 50 AND 80 THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_category
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;

