
-- =========================================================================
-- SYSTEM: Football Ticket Booking System Database Setup Template
-- DESCRIPTION: Pseudo-DDL Template for Table Creation & Data Insertion
-- INSTRUCTIONS: Replace 'TYPE' and the constraint placeholders with your own
--               actual data types, relational keys, and check criteria.
-- =========================================================================

-- DROP TABLES IF THEY ALREADY EXIST TO PREVENT CONFLICTS
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Matches;
DROP TABLE IF EXISTS Users;

-- =========================================================================
-- 1. CREATE USERS TABLE
-- =========================================================================
CREATE TABLE Users (
    user_id int primary key,
    full_name varchar(50),
    email varchar(100) unique,
    role varchar(50) check (role in ('Football Fan', 'Ticket Manager')),
    phone_number varchar(20)
    
    -- Write your constraint to make 'user_id' the Primary Key
    -- Write your constraint to ensure 'email' values are never duplicated
    -- Write your check constraint to restrict 'role' to specific allowed strings
);

-- =========================================================================
-- 2. CREATE MATCHES TABLE
-- =========================================================================
CREATE TABLE Matches (
    match_id int primary key,
    fixture varchar(100),
    tournament_category varchar(50),
    base_ticket_price int check (base_ticket_price >= 0),
    match_status varchar(100) check(match_status in
('Available','Selling Fast','Sold Out','Postponed'))

    
    -- Write your constraint to make 'match_id' the Primary Key
    -- Write your check constraint to prevent negative ticket prices
    -- Write your check constraint to restrict 'match_status' values
);

-- =========================================================================
-- 3. CREATE BOOKINGS TABLE
-- =========================================================================
CREATE TABLE Bookings (
    booking_id int primary key,
    user_id int references Users(user_id),
    match_id int references Matches(match_id) ,
    seat_number varchar(100),
    payment_status varchar(50) check(payment_status in
('Pending','Confirmed','Cancelled','Refunded')),
    total_cost int check (total_cost >= 0)
  
    
    -- Write your constraint to make 'booking_id' the Primary Key
    -- Write your Foreign Key constraint linking 'user_id' to the Users table
    -- Write your Foreign Key constraint linking 'match_id' to the Matches table
    -- Write your check constraint to ensure 'total_cost' is non-negative
    -- Write your check constraint to restrict 'payment_status' values
);

-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO USERS
-- =========================================================================
INSERT INTO Users (user_id, full_name, email, role, phone_number) VALUES
(1, 'Tanvir Rahman', 'tanvir@mail.com', 'Football Fan', '+8801711111111'),
(2, 'Asif Haque', 'asif@mail.com', 'Football Fan', '+8801722222222'),
(3, 'Sajjad Rahman', 'sajjad@mail.com', 'Ticket Manager', '+8801733333333'),
(4, 'Jannat Ara', 'jannat@mail.com', 'Football Fan', NULL);

-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO MATCHES
-- =========================================================================
INSERT INTO Matches (match_id, fixture, tournament_category, base_ticket_price, match_status) VALUES
(101, 'Real Madrid vs Barcelona', 'Champions League', 150.00, 'Available'),
(102, 'Man City vs Liverpool', 'Premier League', 120.00, 'Selling Fast'),
(103, 'Bayern Munich vs PSG', 'Champions League', 130.00, 'Available'),
(104, 'AC Milan vs Inter Milan', 'Serie A', 90.00, 'Sold Out'),
(105, 'Juventus vs Roma', 'Serie A', 80.00, 'Available');

-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO BOOKINGS
-- =========================================================================
INSERT INTO Bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost) VALUES
(501, 1, 101, 'A-12', 'Confirmed', 150.00),
(502, 1, 102, 'B-04', 'Confirmed', 120.00),
(503, 2, 101, 'A-13', 'Confirmed', 150.00),
(504, 2, 101, NULL, NULL, 150.00),
(505, 3, 102, 'C-20', 'Pending', 120.00);


-- q1

select match_id,fixture,base_ticket_price from Matches where match_status='Available' and tournament_category='Champions League'


-- q2
select user_id,full_name,email from Users 
where full_name Ilike 'Tanvir%' or full_name Ilike '%Haque%'

-- q3
select booking_id, user_id, match_id,coalesce(payment_status,'Action Required') as systematic_status from bookings
where payment_status is null

-- q4

select B.booking_id,U.full_name,M.fixture,B.total_cost 
  from bookings B inner Join users U on B.user_id=U.user_id 
  inner join matches M on B.match_id=M.match_id


-- q5

select U.user_id,U.full_name,B.booking_id 
  from users U left join bookings B
  on B.user_id=U.user_id

-- q6

select booking_id,match_id,total_cost 
  from bookings where total_cost > (select avg(total_cost) from bookings)

-- q7
select match_id,fixture,base_ticket_price from matches
order by base_ticket_price desc
limit 2 offset 1
















