select *
from policies
where premium_amount>5000;

select *
from Customers
where address="hyderabad";

select *
from Customer_Policies
where status="active";

select *
from Policies
where duration_years>5;

select c.name,p.policy_name
from Customers c inner join Customer_Policies cp
on c.customer_id=cp.customer_id
inner join Policies p
on cp.customer_policy_id=p.policy_id;


select p.policy_name,p.policy_type,p.premium_amount,p.coverage_amount,p.duration_years,a.agent_name,a.phone,a.email,a.branch
from Policies p inner join	Customer_Policies cp
on p.policy_id=cp.policy_id
inner join Agents a
on a.agent_id=cp.agent_id;


select pp.payment_id, pp.amount, pp.payment_date, pp.payment_mode,
       pp.status_of_payment, p.policy_name, p.policy_type,
       p.premium_amount, p.coverage_amount
from premium_payments pp
inner join customer_policies cp
on pp.customer_policy_id = cp.customer_policy_id
inner join policies p
on cp.policy_id = p.policy_id;


-- show customers with their assigned agents

select c.name, c.email, c.phone,
       a.agent_name, a.email as agent_email, a.branch
from customers c
inner join customer_policies cp
on c.customer_id = cp.customer_id
inner join agents a
on cp.agent_id = a.agent_id;


-- aggregate functions

select count(*) as total_policies
from policies;

select avg(premium_amount) as average_premium_amount
from policies;

select sum(amount) as total_premium_collected
from premium_payments
where status_of_payment = 'paid';

select count(*) as total_claims_filed
from claims;

select *
from policies
where coverage_amount = (
    select max(coverage_amount)
    from policies
);


-- subqueries

select *
from customers
where customer_id not in (
    select customer_id
    from customer_policies
);

select *
from policies
where policy_id not in (
    select cp.policy_id
    from customer_policies cp
    inner join claims cl
    on cp.customer_policy_id = cl.customer_policy_id
);

select *
from policies
where premium_amount > (
    select avg(premium_amount)
    from policies
);

select c.customer_id, c.name, sum(pp.amount) as total_paid
from customers c
inner join customer_policies cp
on c.customer_id = cp.customer_id
inner join premium_payments pp
on cp.customer_policy_id = pp.customer_policy_id
group by c.customer_id, c.name
having sum(pp.amount) > (
    select avg(amount)
    from premium_payments
);

select *
from claims
where claim_amount > (
    select avg(claim_amount)
    from claims
);


-- updates and deletes

update policies
set premium_amount = 8500.00
where policy_id = 1;

update customers
set phone = '9876500000',
    email = 'newemail@gmail.com',
    address = 'new address'
where customer_id = 1;

update claims
set status = 'approved'
where claim_id = 2;

delete from claims
where status = 'rejected';

delete from customers
where customer_id not in (
    select customer_id
    from customer_policies
);


-- views

create view customer_policy_view as
select c.customer_id, c.name, p.policy_name, p.policy_type,
       cp.start_date, cp.end_date, cp.status,
       a.agent_name, a.branch
from customers c
inner join customer_policies cp
on c.customer_id = cp.customer_id
inner join policies p
on cp.policy_id = p.policy_id
inner join agents a
on cp.agent_id = a.agent_id;

create view premium_payment_history_view as
select c.name, p.policy_name, pp.amount, pp.payment_date,
       pp.payment_mode, pp.status_of_payment
from premium_payments pp
inner join customer_policies cp
on pp.customer_policy_id = cp.customer_policy_id
inner join customers c
on cp.customer_id = c.customer_id
inner join policies p
on cp.policy_id = p.policy_id;

create view active_policies_view as
select c.name, p.policy_name, p.policy_type,
       cp.start_date, cp.end_date, cp.status
from customer_policies cp
inner join customers c
on cp.customer_id = c.customer_id
inner join policies p
on cp.policy_id = p.policy_id
where cp.status = 'active';

create view claim_details_view as
select cl.claim_id, c.name, p.policy_name,
       cl.claim_amount, cl.claim_date, cl.status
from claims cl
inner join customer_policies cp
on cl.customer_policy_id = cp.customer_policy_id
inner join customers c
on cp.customer_id = c.customer_id
inner join policies p
on cp.policy_id = p.policy_id;

create view customer_premium_summary_view as
select c.customer_id, c.name,
       coalesce(sum(pp.amount), 0) as total_premium_paid
from customers c
left join customer_policies cp
on c.customer_id = cp.customer_id
left join premium_payments pp
on cp.customer_policy_id = pp.customer_policy_id
group by c.customer_id, c.name;


-- stored procedures

delimiter //

create procedure insert_new_customer(
    in p_customer_id int,
    in p_name varchar(100),
    in p_email varchar(100),
    in p_phone varchar(15),
    in p_address varchar(255),
    in p_registration_date date
)
begin
    insert into customers values (
        p_customer_id, p_name, p_email, p_phone,
        p_address, p_registration_date
    );
end //

create procedure assign_policy_to_customer(
    in p_customer_policy_id int,
    in p_customer_id int,
    in p_policy_id int,
    in p_agent_id int,
    in p_start_date date
)
begin
    insert into customer_policies (
        customer_policy_id, customer_id, policy_id,
        agent_id, start_date, status
    )
    values (
        p_customer_policy_id, p_customer_id, p_policy_id,
        p_agent_id, p_start_date, 'active'
    );
end //

create procedure get_customer_policies(
    in p_customer_id int
)
begin
    select p.policy_name, p.policy_type, p.premium_amount,
           p.coverage_amount, cp.start_date, cp.end_date, cp.status
    from customer_policies cp
    inner join policies p
    on cp.policy_id = p.policy_id
    where cp.customer_id = p_customer_id;
end //

create procedure calculate_total_premium_collected()
begin
    select sum(amount) as total_premium_collected
    from premium_payments
    where status_of_payment = 'paid';
end //

create procedure list_claims_by_status(
    in p_status varchar(50)
)
begin
    select *
    from claims
    where status = p_status;
end //

delimiter ;


-- reports and analysis

select *
from policies
order by premium_amount desc
limit 5;

select c.customer_id, c.name, sum(pp.amount) as total_premium_paid
from customers c
inner join customer_policies cp
on c.customer_id = cp.customer_id
inner join premium_payments pp
on cp.customer_policy_id = pp.customer_policy_id
group by c.customer_id, c.name
order by total_premium_paid desc;

select year(payment_date) as payment_year,
       month(payment_date) as payment_month,
       sum(amount) as monthly_premium_collected
from premium_payments
where status_of_payment = 'paid'
group by year(payment_date), month(payment_date)
order by payment_year, payment_month;

select policy_type, count(*) as total_policies
from policies
group by policy_type;

select status, count(*) as total_claims
from claims
where status in ('approved', 'rejected')
group by status;
