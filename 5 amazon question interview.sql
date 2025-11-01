create database office;
use office;
create table employees(
emp_id int primary key,
name varchar(100),
salary decimal(10,2),
manager_id int);
insert into employees(emp_id,name,salary,manager_id)values
(1,'aditya',98000,null),
(2,'ryan',89000,4),
(3,'mithesh',45000,6),
(4,'harsh',65000,1),
(5,'umkar',84450,2);
select * from employees;
select
e.name as employee_name,
e.salary as employee_salary,
m.name as manager_name,
m.salary as manager_salary
from employees e
join employees m
on e.manager_id = m.emp_id
where e.salary>m.salary;