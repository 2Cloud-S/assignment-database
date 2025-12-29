CREATE DATABASE UNIVERSITY;

USE UNIVERSITY;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL
);

INSERT INTO Department (dept_name) VALUES
('Computer Science'),
('Software Engineering'),
('Physics'),
('Urdu');


CREATE TABLE Teacher (
    teacher_id SERIAL PRIMARY KEY,
    teacher_name VARCHAR(50) NOT NULL,
    subject VARCHAR(30)
);

INSERT INTO Teacher (teacher_name, subject) VALUES
('Sir Ali', 'Data Science'),     -- teacher_id = 1
('Sir Bilal', 'Software Eng'),   -- teacher_id = 2
('Sir Junaid', 'Physics'),        -- teacher_id = 3
('Sir Asim', 'Urdu');             -- teacher_id = 4

CREATE TABLE Student (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    age INT,
    Department VARCHAR(20),
    cgpa FLOAT NOT NULL
);

INSERT INTO Student (student_name, age, Department, cgpa) VALUES
('Waqas Khan', 21, 'BS-DS', 3.4),       -- student_id = 1
('Kashif Khan', 19, 'BS-SE', 3.6),      -- student_id = 2
('Noman Khan', 21, 'BS-Urdu', 3.9),     -- student_id = 3
('Wisal Khan', 18, 'BS-Physics', 3.2);  -- student_id = 4

SELECT s.student_name, d.dept_name
FROM Student s
INNER JOIN Department d
ON s.dept_id = d.dept_id;

SELECT s.student_name, t.teacher_name
FROM Student s
LEFT JOIN Teacher t
ON s.dept_id = t.dept_id;

SELECT s.student_name, t.teacher_name
FROM Student s
RIGHT JOIN Teacher t
ON s.dept_id = t.dept_id;

SELECT *
FROM Student s
LEFT JOIN Teacher t ON s.dept_id = t.dept_id

UNION

SELECT *
FROM Student s
RIGHT JOIN Teacher t ON s.dept_id = t.dept_id;

SELECT s.student_name, t.teacher_name
FROM Student s
CROSS JOIN Teacher t;

SELECT student_name AS name FROM Student
UNION
SELECT teacher_name FROM Teacher;

SELECT student_name AS name FROM Student
UNION ALL
SELECT teacher_name FROM Teacher;

SELECT student_name
FROM Student
WHERE student_name IN (SELECT teacher_name FROM Teacher);

SELECT student_name
FROM Student
WHERE student_name NOT IN (SELECT teacher_name FROM Teacher);
drop database university
