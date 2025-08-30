CREATE DATABASE PRACTICE;
use practice;
create table student(studnet_ID int primary key,student_name varchar(25),age int not null,institute_ID int,course varchar(40));
create table institute(institute_ID int primary key,institute_name varchar(25),city varchar(40));
INSERT INTO institute (institute_ID, institute_name, city) VALUES
(1, 'IIT Delhi', 'Delhi'),
(2, 'IIT Bombay', 'Mumbai'),
(3, 'NIT Trichy', 'Tiruchirappalli'),
(4, 'BITS Pilani', 'Pilani'),
(5, 'IIM Bangalore', 'Bengaluru');
INSERT INTO student (studnet_ID, student_name, age, institute_ID, course) VALUES
(101, 'Amit Sharma', 21, 1, 'Computer Science'),
(102, 'Priya Verma', 22, 1, 'Mechanical Engineering'),
(103, 'Rahul Nair', 23, 2, 'Electrical Engineering'),
(104, 'Sneha Gupta', 21, 2, 'Civil Engineering'),
(105, 'Arjun Reddy', 24, 3, 'Electronics & Communication'),
(106, 'Kavya Iyer', 22, 3, 'Computer Science'),
(107, 'Vikram Singh', 23, 4, 'Information Technology'),
(108, 'Ananya Das', 21, 4, 'Data Science'),
(109, 'Rohit Kumar', 25, 5, 'MBA Finance'),
(110, 'Neha Joshi', 24, 5, 'MBA Marketing');
UPDATE student
SET course = NULL
WHERE studnet_ID = 110;
UPDATE student
SET student_name = NULL
WHERE institute_ID = 3;


select * from student;
select * from institute;


-- Question 1 
select s.student_name,i.institute_name
from student s
inner join institute i
using(institute_id);


-- question 2
select s.student_name, 
	CASE 
        WHEN i.institute_name IS NULL THEN 'Not Assigned'
        ELSE i.institute_name
    END AS institute_name
from student s
left join  institute i
using(institute_id);
SELECT 
    s.student_name,
    COALESCE(i.institute_name, 'Not Assigned') AS institute_name
FROM student s
LEFT JOIN institute i
    ON s.institute_ID = i.institute_ID;


-- question 3
SELECT 
    i.institute_name,
    CASE
        WHEN s.student_name IS NULL THEN 'No Student'
        ELSE s.student_name
    END AS student_name
FROM institute i
LEFT JOIN student s
    USING (institute_id);


-- question 4
SELECT *
FROM student s
LEFT JOIN institute i using(institute_id)
UNION
SELECT *
FROM student s
RIGHT JOIN institute i using(institute_id);

-- question 5
select s.student_name,s.course,i.institute_name
from student s
left join institute i
using(institute_id)
where i.city="mumbai";