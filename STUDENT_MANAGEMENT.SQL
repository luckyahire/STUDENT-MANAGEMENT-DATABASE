create database student_db;                                          
use student_db;
                                                                   
create table students(
student_id int primary key auto_increment,
name varchar(50),
city varchar(50),
age int
);

insert into students
(name,city,age)
values
("rahul","mumbai",20), 
("neha","pune",22),
("amit","delhi",21),
("sara","mumbai",23),
("vikas","delhi",24);

create table courses(
course_id int primary key auto_increment,
course_name varchar(50),
fees int
);

insert into courses
(course_name,fees)
values
("sql",5000),
("python",7000),
("java",6500),
("excel",3000);

create table enrollments(
enroll_id int primary key auto_increment,
student_id int,
course_id int,
marks int,
foreign key(student_id) references students(student_id),
foreign key(course_id) references courses(course_id)
);

insert into enrollments
(student_id,course_id,marks)
values
(1,1,85),
(1,2,78),
(2,1,90),
(3,3,70),
(4,2,88),
(5,4,60);

select * from enrollments;

-- INNER JOIN STUDENT+COURSE+MARKS

select s.name,c.course_name,e.marks
from enrollments e
 join students s on e.student_id = s.student_id
 join courses c on e.course_id = c.course_id;

-- --STUDENTS FROM MUMBAI--

SELECT NAME FROM STUDENTS
WHERE CITY = "MUMBAI";

-- 	 STUDENT NAME COURSE NAME  AVG MARKS 

select course_name,count(e.marks)
from enrollments e
inner join students s on e.student_id = s.student_id           
inner join courses c on e.course_id = c.course_id
group by course_name;

select * from students,courses,enrollments;

-- highesht marks subquery

select s.name , e.marks
from students s
inner join enrollments e on s.student_id = e.student_id
where e.marks = (select max(marks) from enrollments);

-- student without any course

select s.name 
from students s
left join enrollments e on s.student_id = e.student_id
where e.enroll_id is null;
  
 --  view create report view
 
create view student_report as
select s.name,c.course_name,e.marks
from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id;

select * from student_report;

-- index concept

create index idx_student_name
on students(name);

-- average marks on eachb subject

select course_id, avg(marks)
from enrollments
group by course_id;
