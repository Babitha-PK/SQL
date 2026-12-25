# table creation

create database employee;
use employee;
create table employees(employee_id int, employee_name varchar(50),gender enum("M","F"), age int, 
hire_date date, designation varchar(100),dept_id int, location_id int, salary decimal(10,2)); 
create table departments(dept_id int, dept_name varchar(100));
create table location(location_id int, location_name varchar(30));
alter table employees add e_mail varchar(50);
alter table employees modify designation varchar(200);
alter table employees drop column age;
alter table employees rename column hire_date to date_of_joining;
rename table departments to department_info;
rename table location to locations;
truncate table employees;
drop table employees;
drop database employee;
create database employee;
use employee;
create table departments(dept_id int primary key, dept_name varchar(100) unique not null);
create table location(location_id int primary key auto_increment, location_name varchar(100)not null unique);
create table employees(employee_id int primary key, employee_name varchar(50) not null,gender enum("M","F"), age int check(age>=18), 
hire_date date default(current_date()), designation varchar(100),dept_id int, location_id int, salary decimal(10,2),
dept1_id int, foreign key (dept1_id) references departments(dept_id),location1_id int , foreign key(location1_id) references location(location_id));
