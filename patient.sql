create database Basics;
use Basics;

/*patient*/

 create table patient(
	    pid int,
        fname varchar(40),
        lname varchar(40),
        age int,
        bg varchar(10)
    );

insert into patient values (1, 'madhava', 'reddy', 45, 'o+ve');
insert into patient values (2, 'abhinav', 'bandra', 45, 'o-ve');
insert into patient values (3, 'madhava', 'kiran', 52, 'o+ve');
insert into patient values (4, 'hari', 'kiran', 60, 'b-ve');
insert into patient values (5, 'veena', 'kumari', 42, NULL);
insert into patient values (6, 'k_iran', 'kumar', 39, 'b-ve');
insert into patient values (7, 'mahesh%h', 'nambootri', 36, 'b+ve');
insert into patient values (8, 'rahul', 'kumar', 46, 'b-ve');
insert into patient values (9, 'bharat', 'kumar', 56, 'b-ve');

select *from patient;
select age from patient group by age;
SELECT fname,bg from patient group by fname,bg;

/*Table creation wit constraints */

  create table student(
        sid int primary key,
        name varchar(40) not null,
        class varchar(40),
        dob date
    );

  create table product(
        pid int primary key,
        pname varchar(40) not null,
        cost int check(cost > 0),
        manufacturer_name varchar(40),
        manufactured_date date
    );

  create table customer(
        cid int primary key,
        cname varchar(40) not null,
        email varchar(50) unique
    );

 create table emp_details(
        eid int,
        name varchar(40),
        cell_no bigint unique,
        constraint pk_emp primary key(eid, cell_no)
    );
    
    create table state(
        state_id int primary key,
        state_name varchar(40) unique
    );


create table student_new(
        sid int primary key,
        name varchar(40),
        state_id int,
        foreign key(state_id) references state(state_id)
    );
    
    
insert into patient values(1,'Raj','Kumar',45,'O+ve');
insert into patient(pid,fname,lname,age) values(2,'Veena','Reddy',42);
insert into employee values(1,'Ravi','Kumar',28,25000,'db','2018-05-12');
insert into state values(1,'Telangana');

 select * from patient;
select fname,lname from employee;
select distinct bg from patient;
select * from employee limit 5;
select * from employee order by salary desc;
select concat(fname,' ',lname) as fullname from patient;

/*where clause*/ 

select * from patient where age > 40;
select * from employee where salary between 20000 and 40000;
select * from patient where bg in('O+ve','B+ve');
select * from employee where salary is not null;

/*update and delete*/

update patient set age = 50 where pid = 1;
delete from patient where pid = 2;
delete from patient;
truncate table patient;
drop table patient;
select *from patient;

/*Aggregate functions*/

select max(age) as'max age',bg from patient group by bg;
select min(age) as'min age',bg from patient group by bg;
select max(age) as'max age',bg from patient group by bg having max(age)>45;
select min(age) as'min age',bg from patient group by bg having min(age)<45;

/* group by and Having*/

select bg, count(*) from patient group by bg;

select dept, avg(salary)
    from employee
    group by dept
    having avg(salary) > 25000;
    
    /*Subqueries*/
    
select bg, count(*) from patient group by bg;
select dept, avg(salary) from employee group by dept having avg(salary) > 25000;

/*joins*/

select s.name, st.state_name from student_new s
    join state st on s.state_id = st.state_id;

select e1.fname as employee, e2.fname as manager
    from employee e1
    join employee e2 on e1.eid = e2.eid;
    
    show databases;
    use basics;
    show tables;

