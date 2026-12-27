create database 25501a4238_dbmslab_week2;
show databases;
use 25501a4238_dbmslab_week2;
create table fee_payment(
	pay_id int primary key,
	roll_no varchar(12),
    amount decimal(8,2),
    paid_on date
);
show tables;
desc fee_payment;
set autocommit=0;
select @@autocommit;
start transaction;
insert into fee_payment values
(201, 'R245', 7500, '2026-11-15'),
(202, 'R368', 8200, '2026-11-18'),
(203, 'R492', 9500, '2026-11-22');
commit;
select * from fee_payment;
start transaction;
set sql_safe_updates=0;
update fee_payment
set amount = amount + (0.10 * amount);
select * from fee_payment;
rollback;
select * from fee_payment;
-- Q3
create table accounts(
    acc_no int,
    balance decimal(10,2)
);
show tables;
insert into accounts values
(101, 18000),
(102, 22000),
(103, 12500);

select (18000 + 22000 + 12500) as total_before;
select * from accounts;
start transaction;
set sql_safe_updates=0;
update accounts
set balance = balance - 2500
where acc_no = 102;

update accounts
set balance = balance + 2500
where acc_no = 103;

commit;

select * from accounts;

select (18000 + 19500 + 15000) as total_after;

create table student( rollno int,  name varchar(50) );
start transaction;
insert into student values (1, 'Student A');
savepoint s1;
insert into student values (2, 'Student B');
savepoint s2;
insert into student values (3, 'Student C');
rollback to s1;
commit;
select * from student;
start transaction;
insert into student
values
(4, 'Student D');
create table test_table(
id int
);
rollback;
select * from student;