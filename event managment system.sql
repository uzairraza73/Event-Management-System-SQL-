create database EventManagementSystem


-- users:
create table users (
id int primary key,
Firstname varchar(30),
Lastname varchar(30),
Full_name varchar(30),
username varchar(30),
email varchar(30) unique )

insert into users(id, Firstname, Lastname, Full_name, username, email) values 
(111, 'amar', 'ali', 'amar ali', 'amarali', 'amar.ali@example.com'),
(112, 'ahmad', 'raza', 'ahmad raza', 'ahmadraza', 'ahmad.raza@example.com'),
(113, 'shahzaib', 'raza', 'shahzaib raza', 'shahzaibraza', 'shahzaib.raza@example.com'),
(114, 'ghalib', 'raza', 'ghalib raza', 'ghalibraza', 'ghalib.raza@example.com'),
(115, 'uzair', 'raza', 'uzair raza', 'uzairraza', 'uzair.raza@example.com'),
(116, 'abdullah', 'toheed', 'abdullah toheed', 'abdullahtoheed', 'abdullah.toheed@example.com'),
(117, 'muhammad', 'raza', 'muhammad raza', 'muhammadraza', 'muhammad.raza@example.com'),
(118, 'anis', 'ahmad', 'anis ahmad', 'anisahmad', 'anis.ahmad@example.com'),
(119, 'anees', 'raza', 'anees ahmad', 'aneesahmad', 'anees.ahmad@example.com'),
(120, 'suleman', 'aslam', 'suleman aslam', 'sulemanaslam', 'suleman.aslam@example.com');


select * from users

create view user_view as
select id, Firstname, Lastname, Full_name, username, email
from users;

select * from user_view

select * from INFORMATION_SCHEMA.VIEW_TABLE_USAGE
where TABLE_NAME='users'

Create View user_view
with SCHEMABINDING
as
select id, Firstname, Lastname, Full_name, username, email from user_view



-- organizer:
create  table organizer (
organizer_id int primary key,
first_name varchar(30),
last_name varchar(30) )

insert into organizer (organizer_id, first_name, last_name) values
(211, 'alice', 'johnson'),
(212, 'bob', 'smith'),
(213, 'charlie', 'davis'),
(214, 'david', 'wilson'),
(215, 'eve', 'taylor'),
(216, 'frank', 'brown'),
(217, 'grace', 'miller'),
(218, 'hannah', 'anderson'),
(219, 'isaac', 'thomas'),
(220, 'jack', 'white');

select * from organizer

create view organizer_view as
select organizer_id, first_name, last_name
from organizer

select * from organizer_view



-- event:
create table event (
Eid int primary key,
event_name varchar(30),
description varchar(30),
start_date DATE,
end_date DATE,
venue varchar(30),
organizer_id int,
FOREIGN KEY (organizer_id) references organizer(organizer_id) )

insert into event (Eid, event_name, description, start_date, end_date, venue,organizer_id ) values
(311, 'Tech Conference', 'Annual technology conference', '2024-06-15', '2024-06-17', 'Convention Center', 211),
(312, 'Art Exhibition', 'Exhibition of modern art', '2024-07-01', '2024-07-10', 'Gallery 21', 212),
(313, 'Music Festival', 'Three-day music festival', '2024-08-20', '2024-08-22', 'City Park', 213),
(314, 'Food Fair', 'sport festival with university', '2024-09-05', '2024-09-07', 'Downtown Plaza', 214),
(315, 'Charity Run', '5K run for charity', '2024-10-01', '2024-10-01', 'City Stadium', 215),
(316, 'Book Fair', 'culture festival', '2024-11-10', '2024-11-12', 'Library Hall', 216),
(317, 'Fashion Show', 'Showcasing new fashion trends', '2024-12-05', '2024-12-05', 'Expo Center', 217),
(318, 'Startup Pitch', 'Pitch event for new startups', '2024-10-15', '2024-10-15', 'Business Hub', 218),
(319, 'Science Fair', 'showcasing student projects', '2024-09-20', '2024-09-22', 'School Auditorium', 219),
(320, 'Film Festival', 'Showcasing independent films', '2024-11-25', '2024-11-30', 'Cinema Hall', 220);

select * from event

create view event_view as
select Eid, event_name, description, start_date, end_date, venue,organizer_id
from event

select * from event_view

drop table event


-- attendees:
create table attendees ( 
Aid int primary key,
id int,
Eid int,
FOREIGN KEY (Eid) references event(Eid),
FOREIGN KEY (id) references users(id),
)

INSERT INTO attendees (Aid, id, Eid) VALUES
(411, 111, 311),  
(412, 112, 312),  
(413, 113, 313),  
(414, 114, 314), 
(415, 115, 315), 
(416, 116, 316),  
(417, 117, 317),  
(418, 118, 318), 
(419, 119, 319),  
(420, 120, 320); 

select * from attendees

create view attendees_view as
select Aid, id, Eid
from attendees

select * from attendees_view



-- event schedular:
create table event_schedule (
Sid int primary key,
start_date DATE,
end_date DATE,
location varchar(30),
activity varchar(30),
Eid int,
FOREIGN KEY (Eid) references event(Eid) );

insert into event_schedule (Sid, start_date, end_date, location, activity, Eid) values
(511, '2024-06-15', '2024-06-15', 'Main Hall', 'Opening Ceremony', 311),
(512, '2024-06-16', '2024-06-16', 'Room A', 'Keynote Speech', 312),
(513, '2024-06-17', '2024-06-17', 'Room B', 'Networking Event', 313),
(514, '2024-07-01', '2024-07-01', 'Gallery 21', 'Art Installation', 314),
(515, '2024-07-05', '2024-07-05', 'Gallery 21', 'Artist Q&A', 315),
(516, '2024-08-20', '2024-08-22', 'City Park', 'Concert Series', 316),
(517, '2024-09-05', '2024-09-07', 'Downtown Plaza', 'Cooking Demonstrations', 317),
(518, '2024-10-01', '2024-10-01', 'City Stadium', 'Charity Run', 318),
(519, '2024-11-10', '2024-11-12', 'Library Hall', 'Book Signings', 319),
(520, '2024-12-05', '2024-12-05', 'Expo Center', 'Fashion Showcase', 320);

select * from event_schedule

create view event_schedule_view as
select Sid, start_date, end_date, location, activity, Eid
from event_schedule

select * from event_schedule_view

drop table event_schedule




-- booking:
create table booking (
Bid int primary key,
booking_date DATE,
ticket_quantity int,
Eid int,
id int,
FOREIGN KEY (Eid) references event(Eid),
FOREIGN KEY (ID) references users(id) )

insert into booking (Bid, booking_date, ticket_quantity, id, Eid) values
(611, '2024-05-01', 2, 111, 311), 
(612, '2024-05-05', 3, 112, 312),  
(613, '2024-06-10', 1, 113, 313),  
(614, '2024-07-15', 4, 114, 314),  
(615, '2024-08-01', 5, 115, 315),  
(616, '2024-09-01', 2, 116, 316),  
(617, '2024-10-10', 3, 117, 317), 
(618, '2024-10-15', 1, 118, 318),  
(619, '2024-11-20', 4, 119, 319),  
(620, '2024-12-05', 2, 120, 320);  

select * from booking

create view booking_view as
select Bid, booking_date, ticket_quantity, id, Eid
from booking

select * from booking_view



create view event_management_system as
select   
    u.id AS user_id,
    u.Firstname,
    u.Lastname,
    u.Full_name,
    u.username,
    u.email,
    o.organizer_id,
    o.first_name AS organizer_first_name,
    o.last_name AS organizer_last_name,
    e.Eid AS event_id,
    e.event_name,
    e.description AS event_description,
    e.start_date AS event_start_date,
    e.end_date AS event_end_date,
    e.venue AS event_venue,
    a.Aid AS attendee_id,
    b.Bid AS booking_id,
    b.booking_date,
    b.ticket_quantity,
    es.Sid AS schedule_id,
    es.start_date AS schedule_start_date,
    es.end_date AS schedule_end_date,
    es.location AS schedule_location,
    es.activity AS schedule_activity
from users u
left join attendees a ON u.id = a.id
left join event e ON a.Eid = e.Eid
left join organizer o ON e.organizer_id = o.organizer_id
left join booking b ON u.id = b.id AND e.Eid = b.Eid
left join event_schedule es ON e.Eid = es.Eid;

select * from event_management_system


-- Admin Dashboard:

select 
      count (distinct users.id) as total_users,
	  count (distinct event.Eid) as total_event,
	  count (distinct attendees.Aid) as total_attendees
from attendees 
left join users on attendees.id = users.id
left join event on attendees.Eid = event.Eid
       


-- User Registration and Login System:

CREATE TABLE user_session (
    session_id INT IDENTITY(1,1) PRIMARY KEY,
    id INT,
    login_time DATETIME,
    FOREIGN KEY (id) REFERENCES users(id)
);

insert into user_session (id, login_time) values
(111, '2024-11-01 10:00:00'), 
(112, '2024-11-04 11:00:00'),s
(113, '2024-11-05 12:00:00'), 
(114, '2024-11-06 13:00:00'),
(115, '2024-11-05 14:00:00'), 
(116, '2024-11-07 15:00:00'), 
(117, '2024-11-08 16:00:00'), 
(118, '2024-11-03 17:00:00'),
(119, '2024-11-07 18:00:00'), 
(120, '2024-11-04 19:00:00'); 

select * from user_session

drop table user_session

