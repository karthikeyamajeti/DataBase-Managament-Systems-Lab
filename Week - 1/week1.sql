create database 25501A4238_dbmslab_week1;
show databases;
use 25501A4238_dbmslab_week1;
create table course(
	course_id int,
    course_name varchar(60),
    credits int,
    dept_id int
);
desc course;
create table faculty(
	faculty_id int,
    fname varchar(50),
	designation varchar(30),
    salary decimal(10,2),
    join_date date,
	dept_id int
);
desc faculty;
alter table faculty add email varchar(60);
alter table faculty modify fname varchar(80);
alter table course rename column credits to course_credits;
alter table faculty drop column email;
rename table faculty to staff;
rename table staff to faculty;
select * from faculty;
select * from course;
INSERT INTO course (course_name, course_credits)
VALUES
('DBMS', 2),
('Operating Systems', 2),
('Big Data Analytics', 1),
('Machine Learning', 4),
('Computer Networks', 1);
select * from course;
insert into faculty (faculty_id, fname, designation, salary, join_date, dept_id)
values
(201, 'Aditya', 'Professor', 95000.00, '2019-04-12', 10),
(202, 'Meghana', 'Assistant Professor', 72000.00, '2022-08-15', 20),
(203, 'Vikram', 'Associate Professor', 82000.00, '2020-03-18', 10),
(204, 'Sravani', 'Lecturer', NULL, '2023-06-10', 30),
(205, 'Harsha', 'Assistant Professor', 68000.00, '2021-07-22', 20);
select * from faculty;
set sql_safe_updates=0;
update faculty 
set salary = salary + (salary * 0.10) 
where designation = "Assistant Professor";
update faculty
set designation ="Associate Professor"
where designation = "Assistant Professor";
update course
set course_credits = 4
where course_name = 'DBMS';
delete from course
where course_credits<2;
create table student(
	roll_no int,
    name varchar(50),
    branch varchar(30),
	marks int
);
show tables;
insert into student values
(1, 'Aarav', 'CSE', 87),
(2, 'Vennela', 'ECE', 92),
(3, 'Dhruv', 'IT', 81),
(4, 'Tanvi', 'CSE', 95),
(5, 'Nikhil', 'EEE', 76);
select * from student;
create table student_backup like student;
show tables;
create table student_backup like student;
insert into student_backup
select * from student;
select * from student_backup;
truncate table student_backup;
desc student_backup;
select * from student_backup;
drop table student_backup;
show tables;