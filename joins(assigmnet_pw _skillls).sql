create database jumbo;
use jumbo;
create table customer( customer_id int primary key,customer_name varchar(50),city varchar(50));
insert into  customer (customer_id,customer_name,city) values
(1,"Arjum_mehta","mumbai"),
(2,"priya_sharma","delhi"),
(3,"sohan_mishra","bengaluru"),
(4,"sneha_kapoor","pune"),
(5,"karan_singh","jaipur");
create table orders(order_id int,customer_id int,order_date date,order_Amount int);
insert into orders(order_id,customer_id,order_date,order_Amount) values
(101,1,"2024-09-01",4500),
(102,2,"2024-09-05",5200),
(103,1,"2024-09-07",2100),
(104,3,"2024-09-10",8400),
(105,7,"2024-09-12",7600);
create table payments1( payment_id varchar(50) primary key, customer_id int, payment_date date,amount int);
insert into payments1(payment_id,customer_id,payment_date,amount) values
("P001",1,"2024-09-02",4500),
("P002",2,"2024-09-06",5200),
("P003",3,"2024-09-11",8400),
("P004",4,"2024-09-15",3000);

create table employees(employee_id int,employee_name varchar(50),Manager_id int);
insert into employees(employee_id,employee_name,Manager_id) values
(1,"Amit_Khanna",null),
(2,"Neha_Joshi",1),
(3,"Vivek Rao",1),
(4,"Rahul_ Das",2),
(5,"Isha_Kulkarni",2);



#question1:Question 1.
#Retrieve all customers who have placed at least one order.
select distinct(o.customer_id),customer_name from orders as o inner join customer as c  on o.customer_id=c.customer_id;
#questio 2
#Retrieve all customers and their orders, including customers who have not placed any orders.
select o.order_id,c.customer_id,c.customer_name from orders o right join customer as c on o.customer_id=c.customer_id;
#question 3
#Retrieve all orders and their corresponding customers, including orders placed by unknown customers.
SELECT o.customer_id, c.customer_name, o.order_id
FROM orders AS o
LEFT JOIN customer AS c
ON o.customer_id = c.customer_id;
#question 4
# dispaly all customers an#Displayd orders, whether matched or not.
select c.customer_id ,o.order_id,c.customer_name from orders as o right join customer as c on o.customer_id=c.customer_id union select o.customer_id ,o.order_id,c.customer_name from orders as o left join customer as c on o.customer_id=c.customer_id ;
#question 5
#Question 5.
#Find customers who have not placed any orders.
select c.customer_name,c.customer_id from customer  as c left join orders as o on  c.customer_id=o.customer_id where o.order_id is null;

#Question 6.
#Retrieve customers who made payments but did not place any orders.
select c.customer_name ,c.customer_id from customer as c   join payments as p on c.customer_id=p.customer_id left join orders as o on p.customer_id =o.customer_id where o.order_id is null;
#Question 7.
#Generate a list of all possible combinations between Customers and Orders.
select c.customer_id,c.customer_name,o.order_id from customer as c cross join orders as o;

#Question 8.
#Show all customers along with order and payment amounts in one table.
select c.customer_name,c.customer_id ,o.order_id,p.amount  from customer as c left join orders as o on c.customer_id=o.customer_id left join payments1 as p on c.customer_id=p.customer_id;
#question 9
#Question 9.
#Retrieve all customers who have both placed orders and made payments.

select c.customer_name,o.customer_id ,o.order_id,p.amount from customer as c inner join orders as o on c.customer_id=o.customer_Id inner join payments1 as p on o.customer_id=p.customer_id;

select * from payments;