create database CompanyDB;
use CompanyDB;

create table Department (
    dept_id int primary key auto_increment,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table Employee (
    emp_id int primary key auto_increment,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal(15,2),
    dept_id int,
    foreign key (dept_id) references Department(dept_id) on update cascade
);

create table Project (
    project_id int primary key auto_increment,
    emp_id int,
    start_date date default (current_date),
    end_date date,
    foreign key (emp_id) references Employee(emp_id)
);

alter table Employee 
add email varchar(100) unique;

alter table Project 
modify project_name varchar(200);

alter table Project
add CONSTRAINT chk_date 
check (end_date >= start_date);

insert into Department (dept_name, location) values
('IT', 'Ha Noi'),
('HR', 'HCM'),
('Marketing', 'Da Nang');

insert into Employee (emp_name, gender, birth_date, salary, dept_id, email) values
('Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
('Tran Thi B',   0, '1995-05-20', 1200, 1, 'b@gmail.com'),
('Le Minh C',    1, '1988-10-10', 2000, 2, 'c@gmail.com'),
('Pham Thi D',   0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into Project (project_id, project_name, emp_id, start_date, end_date) values
(101, 'Website Redesign',   1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', null);

update Employee 
set salary = salary + 200 
where dept_id = 1;

update Project 
set end_date = '2024-12-31' 
where end_date is null;

delete from Project 
where start_date < '2024-02-01';

select emp_name, email,
    case 
        when gender = 1 then 'Nam'
        else 'Nu'
    end as gender_name
from Employee;

select upper(emp_name) as emp_name,
       timestampdiff(year, birth_date, curdate()) as tuoi
from Employee;

select e.emp_name, e.salary, d.dept_name
from Employee e
join Department d on e.dept_id = d.dept_id;

select emp_name, salary
from Employee
order by salary desc
limit 2;

select d.dept_name, count(e.emp_id) as so_nhan_vien
from Department d
join Employee e on d.dept_id = e.dept_id
group by d.dept_id
having count(e.emp_id) >= 2;

select emp_name, salary
from Employee
where salary > (select avg(salary) from Employee);

select emp_name, email, salary
from Employee
where emp_id in (select emp_id from Project);

