#Insurance Management System

use projects;
show tables;

select * from Customers;
select * from Policies;
select * from Agents;
select * from Customer_Policies;
select * from Premium_Payments;
select * from claims;

#Customers
create table Customers(
customer_id int primary key,
name varchar(100) not null,
email varchar(100) unique,
phone varchar(15),
address varchar(255),
registration_date Date                     
);

#Policies
create table Policies(
policy_id int primary key,
policy_name varchar(100),
policy_type varchar(50),
premium_amount decimal(10,2),
coverage_amount decimal(12,2),
duration_years int
); 

#Agents
create table Agents(
agent_id int primary key,
agent_name varchar(100),
phone varchar(15),
email varchar (100),
branch varchar(100)
);

#Customer Policies
create table Customer_Policies(
customer_policy_id int primary key,
customer_id int,
policy_id int,
agent_id int,
start_date date,
end_date date,
status varchar(50),
foreign key (customer_id) references Customers(customer_id),
foreign key (policy_id) references Policies(policy_id),
foreign key (agent_id) references Agents(agent_id)
);

create table Premium_Payments(
payment_id int primary key,
customer_policy_id int,
amount decimal(10,2),
payment_date date,
payment_mode varchar(50),
status_of_payment varchar(50),
foreign key (customer_policy_id) references Customer_Policies(customer_policy_id)
);

create table claims(
claim_id int primary key,
customer_policy_id int,
claim_amount decimal(12,2),
claim_date varchar(50),
status varchar(50),
foreign key (customer_policy_id) references Customer_Policies(customer_policy_id)
);

insert into customers values
(1, 'arun kumar', 'arun@gmail.com', '9876543210', 'chennai', '2024-01-10'),
(2, 'priya sharma', 'priya@gmail.com', '9876543211', 'mumbai', '2024-01-15'),
(3, 'rahul singh', 'rahul@gmail.com', '9876543212', 'delhi', '2024-02-01'),
(4, 'anitha raj', 'anitha@gmail.com', '9876543213', 'bangalore', '2024-02-10'),
(5, 'vijay kumar', 'vijay@gmail.com', '9876543214', 'hyderabad', '2024-03-05'),
(6, 'meena devi', 'meena@gmail.com', '9876543215', 'pune', '2024-03-12'),
(7, 'karthik rao', 'karthik@gmail.com', '9876543216', 'kolkata', '2024-04-01'),
(8, 'divya sri', 'divya@gmail.com', '9876543217', 'kochi', '2024-04-18'),
(9, 'suresh babu', 'suresh@gmail.com', '9876543218', 'coimbatore', '2024-05-08'),
(10, 'lakshmi priya', 'lakshmi@gmail.com', '9876543219', 'madurai', '2024-05-20');

insert into policies values
(1, 'health secure', 'health', 5000.00, 500000.00, 1),
(2, 'life protect', 'life', 10000.00, 1000000.00, 10),
(3, 'car shield', 'vehicle', 7500.00, 300000.00, 1),
(4, 'home safe', 'home', 12000.00, 1500000.00, 5),
(5, 'travel care', 'travel', 2500.00, 200000.00, 1),
(6, 'family health', 'health', 8000.00, 750000.00, 1),
(7, 'bike protect', 'vehicle', 3000.00, 100000.00, 1),
(8, 'term life', 'life', 6500.00, 1500000.00, 20),
(9, 'senior care', 'health', 9000.00, 600000.00, 1),
(10, 'business cover', 'business', 15000.00, 2000000.00, 3);

insert into agents values
(1, 'ramesh', '9000000001', 'ramesh@insurance.com', 'chennai'),
(2, 'kavitha', '9000000002', 'kavitha@insurance.com', 'mumbai'),
(3, 'mahesh', '9000000003', 'mahesh@insurance.com', 'delhi'),
(4, 'sneha', '9000000004', 'sneha@insurance.com', 'bangalore'),
(5, 'gopal', '9000000005', 'gopal@insurance.com', 'hyderabad'),
(6, 'renuka', '9000000006', 'renuka@insurance.com', 'pune'),
(7, 'balaji', '9000000007', 'balaji@insurance.com', 'kolkata'),
(8, 'swathi', '9000000008', 'swathi@insurance.com', 'kochi'),
(9, 'murugan', '9000000009', 'murugan@insurance.com', 'coimbatore'),
(10, 'deepa', '9000000010', 'deepa@insurance.com', 'madurai');

insert into customer_policies values
(1, 1, 1, 1, '2024-01-15', '2025-01-14', 'active'),
(2, 2, 2, 2, '2024-02-01', '2034-01-31', 'active'),
(3, 3, 3, 3, '2024-02-10', '2025-02-09', 'active'),
(4, 4, 4, 4, '2024-03-01', '2029-02-28', 'active'),
(5, 5, 5, 5, '2024-03-15', '2025-03-14', 'active'),
(6, 6, 6, 6, '2024-04-01', '2025-03-31', 'active'),
(7, 7, 7, 7, '2024-04-15', '2025-04-14', 'active'),
(8, 8, 8, 8, '2024-05-01', '2044-04-30', 'active'),
(9, 9, 9, 9, '2024-05-15', '2025-05-14', 'active'),
(10, 10, 10, 10, '2024-06-01', '2027-05-31', 'active');

insert into premium_payments values
(1, 1, 5000.00, '2024-01-15', 'upi', 'paid'),
(2, 2, 10000.00, '2024-02-01', 'card', 'paid'),
(3, 3, 7500.00, '2024-02-10', 'cash', 'paid'),
(4, 4, 12000.00, '2024-03-01', 'net banking', 'paid'),
(5, 5, 2500.00, '2024-03-15', 'upi', 'paid'),
(6, 6, 8000.00, '2024-04-01', 'card', 'paid'),
(7, 7, 3000.00, '2024-04-15', 'cash', 'paid'),
(8, 8, 6500.00, '2024-05-01', 'net banking', 'paid'),
(9, 9, 9000.00, '2024-05-15', 'upi', 'paid'),
(10, 10, 15000.00, '2024-06-01', 'card', 'paid');

insert into claims values
(1, 1, 25000.00, '2024-06-10', 'approved'),
(2, 2, 50000.00, '2024-07-15', 'pending'),
(3, 3, 30000.00, '2024-08-01', 'approved'),
(4, 4, 100000.00, '2024-08-20', 'pending'),
(5, 5, 15000.00, '2024-09-05', 'rejected'),
(6, 6, 40000.00, '2024-09-18', 'approved'),
(7, 7, 12000.00, '2024-10-02', 'pending'),
(8, 8, 75000.00, '2024-10-25', 'approved'),
(9, 9, 35000.00, '2024-11-10', 'rejected'),
(10, 10, 125000.00, '2024-11-28', 'pending');