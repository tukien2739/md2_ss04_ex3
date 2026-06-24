CREATE TABLE students (
student_id INT NOT NULL,
full_name VARCHAR(100) NOT NULL,
birth_date DATE NOT NULL,
gender VARCHAR(1) NOT NULL,
email VARCHAR(50),
PRIMARY KEY (student_id)
);


INSERT INTO students (student_id, full_name, birth_date, gender, email)
VALUES 
('1', 'Nguyen Van A', '2000-10-01', 'M', 'nguyenvana@sample.com'),
('2', 'Nguyen Thi B', '2001-11-20', 'F', 'nguyenthib@sample.com'),
('3', 'Nguyen Thi C', '2001-11-03', 'F', 'nguyenthic@sample.com'),
('4', 'Nguyen Van D', '2001-11-04', 'M', NULL),
('5', 'Nguyen Thi E', '2001-11-05', 'F', 'nguyenthie@sample.com');
SELECT * FROM students;
SELECT student_id, full_name, email FROM students;

UPDATE students 
SET email = 'sv4@sample.com' 
WHERE student_id = 4;

SELECT * FROM students;
UPDATE students
SET gender = 'F'
WHERE student_id = 5;

DELETE FROM students
WHERE student_id = 3;

SELECT * FROM students;

-- SELECT * FROM students WHERE birth_date BETWEEN '2001-01-01' AND '2005-12-01';
SELECT * FROM students
WHERE YEAR(birth_date) BETWEEN 2000 AND 2001;

SELECT * FROM students 
WHERE gender IN ('M', 'F');

SELECT * FROM students
WHERE student_id IN ('1', '4', '5');

SELECT student_id, full_name, birth_date FROM students;