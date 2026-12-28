SHOW DATABASES;
CREATE DATABASE school_db;
USE school_db;
Tables
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT,
    course VARCHAR(100)
);
SHOW TABLES;
INSERT INTO students (name,age,course)
VALUES ('Victor Juma',36,'Data Science'),
('Purity Ondieki',22,'Data Science and Production Engineering'),
('Stephanie Banda',28,'Data Science'),
('Robert Maina',19,'Data Science'),
('Neto Obala',34,'Cyber Security');
('Pambo Saru',30,' Data Science');
SELECT * FROM students;
SELECT * FROM students WHERE course = 'Data Science';
DELETE FROM students WHERE id =5;
DELETE FROM students WHERE id IN (6,7,8);
SELECT* FROM students;
DELETE FROM students WHERE id IN(9,10,11,12);
SELECT* FROM students;
UPDATE students SET age = (25) WHERE id =(3);
SELECT *FROM students;
INSERT INTO students (name,age,course)
VALUES ('Pambo Saru',30,'Msc Data Science');
SELECT *FROM students;
SELECT *FROM students ORDER BY age ASC;
SELECT *FROM students ORDER BY name ASC;
SELECT COUNT(*) AS total_students FROM students;
SELECT AVG(age) AS average_age FROM students;
ALTER TABLE students ADD COLUMN gender VARCHAR(10);
ALTER TABLE students ADD COLUMN phone VARCHAR(15);
SELECT *FROM  students;
UPDATE  students SET gender = 'Female'WHERE id IN(2,3,14);
UPDATE  students SET gender = 'Male'WHERE id IN(1,4,13);
ALTER TABLE students ADD CONSTRAINT unique_phone UNIQUE (phone);
UPDATE students SET phone ='0701419549'WHERE id =1;
UPDATE students SET phone ='0748172192'WHERE id =2;
UPDATE students SET phone ='07043312879'WHERE id =3;
UPDATE students SET phone ='0711981536'WHERE id =4;
UPDATE students SET phone ='0729351540'WHERE id =13;
UPDATE students SET phone ='0707467459'WHERE id =14;
SELECT id,name,gender,phone FROM students;
UPDATE students SET phone ='0704312879' WHERE id=3;
SELECT gender,COUNT(*) AS total
FROM students 
GROUP BY gender;
INSERT INTO students (name, age, course, gender, phone)
VALUES ('Antonina Kagendo', 29, 'Data Science', 'Female', '0706751106');
INSERT INTO students (name, age, course, gender, phone)
VALUES ('Meshack Mutinda',32,'Data Science','Male','0726578086');
SELECT * FROM students WHERE gender = 'Female';
SELECT name, course FROM students WHERE course = 'Data Science';
SELECT name, age FROM students ORDER BY age ASC;
SELECT * FROM students WHERE phone = '0701419549';
SELECT *FROM students WHERE id='3';
UPDATE students SET name = 'Purity Bonareri Ondieki' WHERE id =2;
SELECT name,course ,phone
FROM students;
ALTER TABLE students ADD COLUMN grade VARCHAR(5);
SELECT id,name,grade FROM students;
ALTER TABLE students RENAME COLUMN course to Programme;
ALTER TABLE students ADD COLUMN course VARCHAR (100) AFTER phone;
ALTER TABLE students MODIFY COLUMN programme VARCHAR(100) AFTER phone;
UPDATE students SET  course ='CSC 209';
UPDATE students SET grade = 'A' WHERE id IN (1, 3, 15);
UPDATE students SET grade = 'B' WHERE id IN (2, 13, 18);
UPDATE students SET grade = 'C' WHERE id IN (4, 14);
SELECT id, name, CONCAT(LEFT(phone, 7), '***') AS phone
FROM students;
UPDATE students SET phone = CONCAT(LEFT(phone, 7), '***');
SELECT id, name, phone FROM students;
SELECT AVG(
  CASE grade
    WHEN 'A' THEN 4
    WHEN 'B' THEN 3
    WHEN 'C' THEN 2
    WHEN 'D' THEN 1
    WHEN 'E' THEN 0
  END
) AS mean_grade
FROM students;