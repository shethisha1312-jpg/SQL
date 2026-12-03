create database pro2;
use pro2;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(20),
    last_name VARCHAR(20),
    email VARCHAR(50),
    registrationdate DATE
);

-- 2. Insert 5 Records

INSERT INTO customers (customer_id, first_name, last_name, email, registrationdate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'isha', 'Sheth', 'isha@email.com', '2023-01-10'),
(4, 'chami', 'Patel', 'charmi@email.com', '2023-05-20'),
(5, 'karan', 'Mehta', 'karan@email.com', '2024-02-15');

select * from customers;

create table orders (order_id int primary key,customer_id int,order_date date,total_amount decimal(10,2));
insert into orders(order_id ,customer_id,order_date,total_amount)
values
(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75),
(103,3,'2023-06-05',153.55),
(104,4,'2024-05-09',140.45),
(105,5,'2022-04-12',190.55);

select * from orders;

create table employees (emp_id int primary key,first_name varchar(30),last_name varchar(30),department varchar(20),hire_date date ,salary decimal(10,2));
insert into employees values
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000),
(3, 'Isha', 'Sheth', 'IT', '2021-05-20', 60000),
(4, 'Karan', 'Jani', 'Finance', '2021-06-21', 75000),
(5, 'Jay', 'Patel', 'Marketing', '2022-09-15', 80000);
select * from employees;

select o.order_id,o.customer_id,c.first_name,c.last_name,c.email,o.order_date,o.total_amount from orders o inner join customers c on  o.customer_id = c.customer_id;

select c.customer_id,c.first_name,c.last_name,c.email,o.order_id,o.order_date,o.total_amount from  customers c left join orders o on  c.customer_id = o.customer_id;

select o.order_id,o.customer_id,o.order_date,o.total_amount,c.first_name,c.last_name,c.email from  customers c right join orders o on  c.customer_id = o.customer_id;

select c.customer_id,c.first_name,c.last_name,o.order_id,o.order_date,o.total_amount from customers c left join  orders o on  c.customer_id = o.customer_id
union
select c.customer_id,c.first_name,c.last_name,o.order_id,o.order_date,o.total_amount from  customers c right join orders o on  c.customer_id = o.customer_id;

select c.customer_id,c.first_name,c.last_name,o.total_amount from  customers c inner join orders o on  c.customer_id = o.customer_id where o.total_amount > (select avg(total_amount) from orders);

select * from employees where salary > (select avg(salary) from employees);

select order_id , order_date, year(order_date) as order_year,month(order_date) as order_month from orders;

select order_id,order_date,CURDATE() as currentdate,DATEDIFF(CURDATE(), order_date) as Difference_Days from  orders;

select order_id,order_date,date_format(order_date, '%d-%b-%Y') as formatted_date from  orders;

select customer_id,concat(first_name, ' ', last_name) as full_name from  customers; 

select customer_id,replace(first_name, 'vaidehi', 'berani') as first_name from customers;

select customer_id,upper(first_name) as upper_first_name,lower(last_name) as lower_last_name from customers;

select customer_id,trim(email) as trimmed_email from customers;

select order_id,order_date,total_amount,sum(total_amount) over (order by order_date) as running_total from orders;

select order_id,total_amount,rank() over (order by total_amount desc) as order_rank from  orders;

select order_id,total_amount,case
        when total_amount > 1000 then '10% Discount'
        when total_amount > 500 then '5% Discount'
        else 'No Discount'
    end as discount from  orders;
    
select emp_id,first_name,last_name,salary,case
        when salary >= 70000 then 'HIGH'
        when salary >= 50000 then 'MEDIUM'
        else 'LOW'
    end as salary_category from employees;