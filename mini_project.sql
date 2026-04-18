-- Xóa database cũ đã tồn tại để khởi tạo lại từ đầu
drop database if exists elearning_online;

create database elearning_online;
use elearning_online;

create table Student(
	student_id int auto_increment primary key,
    FullName varchar(50) not null,
    Dob date not null,
    Email varchar(50) unique
);

create table teacher(
	teacher_id int auto_increment primary key,
    teacher_name varchar(50) not null,
    Email varchar(50) unique
);

create table course (
	course_id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    description varchar(150),
    session smallint not null default 1,
    foreign key (teacher_id) references teacher(teacher_id)
);

create table enrollment(
	enrollment_id int auto_increment primary key,
    student_id int,
    course_id int,
    enroll_date date default (current_date),
    unique(student_id, course_id),
    foreign key (student_id) references Student(student_id),
    foreign key (course_id) references course(course_id)
);    

-- ĐÃ SỬA LỖI CỦA THẦY Ở BẢNG NÀY ĐỂ CHẠY ĐƯỢC
create table score(
	score_id int auto_increment primary key,
	mid_score decimal(4, 2) check(mid_score between 0.0 AND 10.0),
    final_score decimal(4, 2) check(final_score between 0.0 AND 10.0),
    student_id int,
	course_id int, -- Đổi student_id bị lặp thành course_id
    unique(student_id, course_id),
    foreign key (student_id) references Student(student_id),
    foreign key (course_id) references course(course_id)
);

insert into teacher (teacher_name, Email) values 
('Nguyen Van A', 'anv@gmail.com'),
('Tran Thi B', 'btt@gmail.com'),
('Le Van C', 'clv@gmail.com'),
('Pham Minh D', 'dpm@gmail.com'),
('Hoang Lan E', 'ehl@gmail.com');

insert into course (course_name, teacher_id, description, session) values 
('SQL Basic', 1, 'Co ban ve truy van du lieu', 12),
('Java Core', 2, 'Lap trinh huong doi tuong voi Java', 20),
('Web Front-end', 3, 'HTML, CSS, JS co ban', 15),
('Python for Data', 1, 'Phan tich du lieu voi Python', 18),
('Mobile App', 4, 'Phat trien ung dung Android', 24);

insert into Student (FullName, Dob, Email) values 
('Nguyen Van Hung', '2002-05-20', 'hungnv@gmail.com'),
('Le Thu Ha', '2003-10-12', 'halt@gmail.com'),
('Tran Minh Quan', '2001-02-28', 'quantm@gmail.com'),
('Pham Duc Anh', '2004-12-05', 'anhpd@gmail.com'),
('Vu Hoang Yen', '2002-08-15', 'yenvh@gmail.com');

insert into enrollment (student_id, course_id, enroll_date) values 
(1, 1, '2024-01-10'),
(1, 2, '2024-01-11'),
(2, 1, '2024-01-10'),
(3, 3, '2024-01-15'),
(4, 5, '2024-02-01');

insert into score (mid_score, final_score, student_id, course_id) values 
(8.5, 9.0, 1, 1),
(7.0, 6.5, 2, 1),
(9.0, 8.0, 3, 3),
(6.0, 7.5, 4, 5),
(10.0, 10.0, 1, 2);

update Student set Email = 'hungnguyen_new@gmail.com' where student_id = 1;
update course set description = 'Hoc SQL tu co ban den nang cao' where course_id = 1;update score set final_score = 7.5 where student_id = 2 and course_id = 1;
delete from score where student_id = 4 and course_id = 5;
delete from enrollment where student_id = 4 and course_id = 5;

select * from Student;
select * from teacher;
select * from course;
select * from enrollment;
select * from score;