create database pro1;
use pro1;

create table customers(customer_id int primary key , name varchar (20),email varchar(15),address varchar (30));
INSERT INTO customers (customer_id, name, email, address)
VALUES
(1, 'isha', 'isha@gmail.com', 'Ahmedabad'),
(2, 'Priya', 'priya@gmail.com', 'Surat'),
(3, 'Amit', 'amit@gmail.com', 'Vadodara'),
(4, 'Neha', 'neha@gmail.com', 'Rajkot'),
(5, 'Karan', 'karan@gmail.com', 'Gandhinagar');

select * from customers; 

update customers set address = "Mumbai" where customer_id = 2;

delete from  customers where customer_id = 5;

select * from customers where name = "Alice";

-- 2nd table


create table  orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    totalamount decimal(10,2)
);


insert into orders values (1, 1, '2026-11-01', 2500);
insert into orders values (2, 2, '2026-11-05', 1800);
insert into orders values (3, 1, '2026-11-10', 3200);
insert into orders values (4, 3, '2026-11-15', 4500);
insert into orders values  (5, 4, '2026-11-20', 1200);


select * from orders where customer_id = 1;	


update orders set totalamount = 3000 where order_id = 2;
select * from orders;

delete from orders where order_id = 5;
select * from orders;


select * from orders where 	order_date >= current_date() - interval 30 day;


select max(totalamount) from orders;

select min(totalamount) from orders;

select avg(totalamount) from orders;


-- 3rd table
 create table products (
    product_id int primary key,
    product_name varchar(30),
    price decimal(10,2),
    stock int
);


insert into  products values (1, 'Laptop', 55000, 10);
insert into Products values  (2, 'Mouse', 800, 25);
insert into Products values (3, 'Keyboard', 1500, 15);
insert into Products values (4, 'Monitor', 12000, 8);
insert into Products values (5, 'Headphones', 2000, 0);

select * from  products order by price desc;

update products set price = 1000 where product_id = 2;
select * from products;

set sql_safe_updates = 0;
delete from  products  where stock = 0;

select * from  products where price between 500 and 2000;

select  MAX(price) as MaximumPrice from  products;
select  MIN(price) as MinimumPrice from products;

-- 4th table

create table  orderdetails (
    orderdetail_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    subtotal decimal(10,2)
);

insert into orderdetails values (1, 101, 1, 2, 110000);
insert into orderdetails values (2, 101, 2, 3, 2400);
insert into orderdetails values (3, 102, 3, 1, 1500);
insert into orderdetails values (4, 103, 4, 2, 24000);
insert into orderdetails values (5, 104, 5, 4, 7200);

select * from  orderdetails where order_id = 101;

select SUM(subtotal) as totalrevenue from orderdetails;

select  product_id, SUM(quantity) as totalquantity from orderdetails group by product_id order by totalquantity desc  limit 3;

select  COUNT(*) AS TimesSold from  orderdetails where product_id = 2;




