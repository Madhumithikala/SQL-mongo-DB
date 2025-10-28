cmd
>mysql -uroot -proot
system cls;
show databases;
CREATE DATABASE dbone;

USE dbone;

show tables;

CREATE TABLE employees();

CREATE TABLE employees(
eid int,
ename VARCHAR(32), 
esal  float
);

DESC employees


SELECT *FROM employees;


INSERT INTO employees
VALUES
(101,'Rahul',45000.45);
===============================
class-2

mysql -uroot -proot

system cls;

CREATE DATABASE dbtwo;

USE dbtwo;
CREATE TABLE employees();


CREATE TABLE employees(
eid int,
ename VARCHAR(32),
esal FLOAT,
loc VARCHAR(32)
);

DESC employees;


mysql> DESC employees;
+-------+-------------+------+-----+---------+-------+
| Field | Type        | Null | Key | Default | Extra |
+-------+-------------+------+-----+---------+-------+
| eid   | int         | YES  |     | NULL    |       |
| ename | varchar(32) | YES  |     | NULL    |       |
| esal  | float       | YES  |     | NULL    |       |
| loc   | varchar(32) | YES  |     | NULL    |       |
+-------+-------------+------+-----+---------+-------+
4 rows in set (0.03 sec)


SELECT *FROM employees;

INSERT INTO employees
VALUES
(101,'Rahul',45000.45,'Wayanad');

INSERT INTO employees
VALUES
(102,'Sonia',55000.55,'New Delhi'),
(103,'Priyanka',65000.65,'New Delhi');

INSERT INTO employees(eid,ename,loc)
VALUES
(104,'Modi','Bangalore');

INSERT INTO employees(eid,ename)
VALUES
(105,'Amith');


UPDATE employees
SET ename="Rahul Gandhi JI"
WHERE eid=101;

UPDATE employees
SET esal=400;


DELETE FROM employees
WHERE eid=105;

DELETE FROM employees;

=================================
mysql -uroot -proot
system cls;

show databases;
USE dbtwo;
show tables;

CREATE TABLE employees(
eid int,
ename VARCHAR(32),
esal float,
loc VARCHAR(32)
);
DESC employees;

SELECT eid,ename 
FROM employees;

SELECT eid AS Employee_Id,
       ename AS Name,
	   loc AS Location
FROM employees;


SELECT eid AS "Employee Id",
       ename AS Name,
	   loc AS Location
FROM employees;
==========================================
CONSTRAINT ON mysql ? rules ON data
NOT NULL      -  NULL VALUES NOT allowed,but duplicate allowed
UNIQUE        -  duplicates are NOT allowed but NULL VALUES allowed
CHECK
DEFAULT 
PRIMARY KEY  - NOT NULL +UNIQUE 
FOREIGN KEY 
INDEX

DROP TABLE employees;

CREATE TABLE employees(
eid INT UNIQUE,
ename VARCHAR(32) NOT NULL,
esal  float,
age  int,
loc VARCHAR(32) DEFAULT 'Bangalore'
);

DESC employees;

INSERT INTO employees
VALUES
(101,'Rahul',45000.45,46,'Wayanad');

INSERT INTO employees(ename,esal,age,loc)
VALUES
('Sonia',55000.55,80,'New Delhi');

INSERT INTO employees(eid,esal,age,loc)
VALUES
(103,75000.75,71,'New Delhi');

INSERT INTO employees(eid,ename,esal,age)
VALUES
(104,'Modi',75000,78);



INSERT INTO employees(eid,ename,esal,age)
VALUES
(105,'Rajni',85000,8);

=====================================
DROP TABLE employees;


CREATE TABLE employees(
eid INT UNIQUE,
ename VARCHAR(32) NOT NULL,
esal float,
age INT CHECK(age>=18),
loc VARCHAR(32) DEFAULT 'Bangalore'
);

DESC employees;
INSERT INTO employees
VALUES
(105,'Rajni',85000,8,'Chennai');

===========================================
class-4

mysql -uroot -proot
system cls

show databases;

DROP DATABASE dbtwo;


CREATE DATABASE dbthree;

USE dbthree;

CREATE TABLE EMPLOYEES(
eid int,
ename VARCHAR(32) NOT NULL, 
esal FLOAT NOT NULL,
age INT check(age>=18),
PRIMARY KEY(eid)
);

DESC employees;


INSERT INTO employees
VALUES
(101,'Rahul',45000.45,48);

INSERT INTO employees(ename,esal,age)
VALUES
('Modi',75000.75,81);
==============================
CREATE TABLE orders(
order_Id int,
details VARCHAR(32) NOT NULL,
price FLOAT NOT NULL,
status VARCHAR(32) DEFAULT 'Open',
PRIMARY KEY(order_Id)
);
DESC orders;

mysql> DESC orders;
+----------+-------------+------+-----+---------+-------+
| Field    | Type        | Null | Key | Default | Extra |
+----------+-------------+------+-----+---------+-------+
| order_Id | int         | NO   | PRI | NULL    |       |
| details  | varchar(32) | NO   |     | NULL    |       |
| price    | float       | NO   |     | NULL    |       |
| status   | varchar(32) | YES  |     | Open    |       |
+----------+-------------+------+-----+---------+-------+
4 rows in set (0.00 sec)

INSERT INTO orders
VALUES
(10001,'Marker Pen1',35,'Closed');

SELECT *FROM orders;

INSERT INTO orders(order_Id,details,price)
VALUES
(10004,'Iphone 5s',50000);
===========================================
DROP TABLE employees;

CREATE TABLE bunit(
b_Id int,
name VARCHAR(32) NOT null,
loc VARCHAR(32) NOT null,
PRIMARY KEY(b_Id)
);
DESC bunit;

CREATE TABLE employees(
eid int,
ename VARCHAR(32) NOT NULL,
esal FLOAT NOT NULL,  
bu_Id INT, 
age INT CHECK(age>=18),
PRIMARY KEY(eid),
FOREIGN KEY(bu_Id) REFERENCES bunit(b_Id)
);

DESC employees;

INSERT INTO bunit
VALUES
(1001,'ATT','NY'),
(1002,'COLT','London'),
(1003,'Airtel','Mumbai');

INSERT INTO employees
VALUES
(101,'Rahul',45000,1003,45);


INSERT INTO employees
VALUES
(102,'Sonia',45000,1003,75);


INSERT INTO employees
VALUES
(103,'Priyanka',65000,1003,42);

SELECT 
	employees.ename,
	bunit.name
	FROM
employees, 
bunit
WHERE employees.bu_Id=bunit.b_Id;

INSERT INTO employees
VALUES
(104,'Gnanesh',75000,1002,21);
=========================================
class-5

mysql -uroot -proot
system cls;
show databases;
DROP DATABASE dbthree;

CREATE DATABASE db4;
USE db4;

CREATE TABLE customers();
CREATE TABLE orders();

CREATE TABLE customers(
c_Id int,
c_Name VARCHAR(32) NOT null,
c_Loc VARCHAR(32) DEFAULT 'Bangalore',
PRIMARY KEY(c_Id)
);

DESC customers
mysql> DESC customers
    -> ;
+--------+-------------+------+-----+-----------+-------+
| Field  | Type        | Null | Key | Default   | Extra |
+--------+-------------+------+-----+-----------+-------+
| c_Id   | int         | NO   | PRI | NULL      |       |
| c_Name | varchar(32) | NO   |     | NULL      |       |
| c_Loc  | varchar(32) | YES  |     | Bangalore |       |
+--------+-------------+------+-----+-----------+-------+
3 rows in set (0.02 sec)

CREATE TABLE orders(
o_Id int,
o_Details VARCHAR(32) NOT null,
o_price FLOAT NOT NULL,
c_Id int,
o_Status VARCHAR(32) DEFAULT 'Open',
PRIMARY KEY(o_Id),
FOREIGN KEY(c_Id) REFERENCES customers(c_Id)
);


DESC orders;

mysql> DESC orders;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| o_Id      | int         | NO   | PRI | NULL    |       |
| o_Details | varchar(32) | NO   |     | NULL    |       |
| o_price   | float       | NO   |     | NULL    |       |
| c_Id      | int         | YES  | MUL | NULL    |       |
| o_Status  | varchar(32) | YES  |     | Open    |       |
+-----------+-------------+------+-----+---------+-------+
5 rows in set (0.00 sec)



INSERT INTO customers
VALUES
(101,'Rahul','Bangalore'),
(102,'Sonai','New Delhi'),
(103,'Priyanka','Bangalore'),
(104,'Modi','New Delhi');

INSERT INTO orders
VALUES
(10001,'Marker Pen',45,101,'Open');

INSERT INTO orders
VALUES
(10002,'Parker Pen',450,101,'Delivered'),
(10003,'Samsung s24',44450,101,'Delivered'),
(10004,'Samsung TV',23450,102,'Delivered'),
(10005,'Samsung Watch',450,102,'Pending'),
(10006,'Samsung Pad',450,102,'Delivered'),
(10007,'Nynka1',1450,103,'Delivered'),
(10008,'Nynka2',2250,103,'Delivered'),
(10009,'Nynka3',1450,103,'Delivered'),
(10010,'Rolex',2222450,103,'Delivered');


INSERT INTO orders
VALUES
(10011,'MP1',45,104,'Open'),
(10012,'MP2',45,104,'Delivered'),
(10013,'MP3',45,104,'Open'),
(10014,'MP4',45,104,'Delivered'),
(10015,'MP5',45,104,'Open'),
(10016,'MP6',45,104,'Delivered'),
(10017,'MP7',45,104,'Open'),
(10018,'MP8',45,104,'Delivered'),
(10019,'MP9',45,104,'Delivered'),
(10020,'MP10',45,104,'Delivered');



1.write SQL query TO FETCH ALL customers?
2.write SQL query TO FETCH ALL customers belongs TO 'Bangalore'?
3.write SQL query - display NO OF orders?
4.write sql query TO FETCH customer name,ORDER name AND price
FROM customers,orders table?


1.write SQL query TO FETCH ALL customers?
SELECT *FROM customers;

SELECT c_Id AS "Customer ID",
       c_Name AS Name,
	   c_Loc AS Location
FROM
customers;

2.write SQL query TO FETCH ALL customers belongs TO 'Bangalore'?

SELECT *FROM customers WHERE c_Loc="Bangalore";

3.write SQL query - display NO OF orders?
SELECT COUNT(*) AS "No of orders"
FROM orders;


mysql> SELECT COUNT(*) AS "No of orders"
    -> FROM orders;
+--------------+
| No of orders |
+--------------+
|           20 |
+--------------+
1 row in set (0.01 sec)
4.write sql query TO FETCH customer name,ORDER name AND price
FROM customers,orders table?


SELECT 
*
FROM 
customers, orders
WHERE customers.c_Id = orders.c_Id;



SELECT 
*
FROM 
customers c, orders o
WHERE c.c_Id = o.c_Id;

SELECT 
	cust.c_Name AS "Customer Name",
	ord.o_Details AS "Order Details",
	ord.o_Price AS "Price"
FROM 
customers cust, orders ord
WHERE cust.c_Id = ord.c_Id;
================================
class-6

mysql -uroot -proot
system cls
show databases;

DROP DATABASE  db4;
CREATE DATABASE db5;
USE db5;

CREATE TABLE employees(
eid int, 
ename VARCHAR(32) NOT null,
esal FLOAT NOT NULL,
loc  VARCHAR(32) DEFAULT 'Bangalore',
age  INT CHECK(age>=18),
PRIMARY KEY(eid)
);

DESC employees;
mysql> DESC employees;
+-------+-------------+------+-----+-----------+-------+
| Field | Type        | Null | Key | Default   | Extra |
+-------+-------------+------+-----+-----------+-------+
| eid   | int         | NO   | PRI | NULL      |       |
| ename | varchar(32) | NO   |     | NULL      |       |
| esal  | float       | NO   |     | NULL      |       |
| loc   | varchar(32) | YES  |     | Bangalore |       |
| age   | int         | YES  |     | NULL      |       |
+-------+-------------+------+-----+-----------+-------+
5 rows in set (0.02 sec)

============================================

INSERT INTO employees
VALUES
(101,'Rahul',45000.45,'Bangalore',42),
(102,'Sonai',15000.45,'New Delhi',80),
(103,'Priyanka',25000.45,'Bangalore',42),
(104,'Alia',35000.45,'Bangalore',32),
(105,'Modi',45000.45,'New Delhi',82),
(106,'Amith',55000.45,'New Delhi',72),
(107,'Vijay',65000.45,'Chennai',56),
(108,'Vijay Sethu',15000.45,'Chennai',52),
(109,'Vinay',25000.45,'Chennai',26),
(110,'Maddi',35000.45,'Hyderabad',22),
(111,'Gnanesh',95000.45,'Bangalore',21);

1.write SQL TO FETCH ALL employees their name starts WITH 'R'
2.write SQL TO FETCH ALL employees their name Ends WITH 'i'
3.write SQL TO FETCH ALL employees their name 3rd CHAR IS 'j'

==============================================================

class-7
===========
mysql -uroot -proot
system cls;

show databases;
DROP DATABASE db5;
CREATE DATABASE db6;

USE db6;
CREATE TABLE employees(
eid int,
ename VARCHAR(32),
esal int
);


DESC employees;
INSERT INTO employees
VALUES
(101,'Rahul',45000),
(102,'Sonia',55000),
(103,'Priya',65000);


1.ADD new COLUMN TO existing table
2.modify colum data type TO table
3.DELETE exesting COLUMN FROM table
4.ADD new CONSTRAINT TO your TABLE/column
5.modify CONSTRAINT  
6.DROP CONSTRAINT FROM TABLE

1.ADD new COLUMN TO existing table

ALTER TABLE employees
ADD loc VARCHAR(32);

DESC employees;

2.modify colum data type TO table
modify COLUMN ie esal FROM INT to float

ALTER TABLE employees
modify esal float;

3.DELETE exesting COLUMN FROM table
ALTER TABLE employees
DROP column loc;

4.ADD new CONSTRAINT TO your TABLE/COLUMN
ADD PRIMARY KEY CONSTRAINT TO your TABLE employees

ALTER TABLE employees
ADD PRIMARY KEY(eid);

6.DROP CONSTRAINT FROM TABLE
ALTER TABLE employees
DROP  PRIMARY KEY;


5.modify CONSTRAINT ?

ALTER TABLE employees
modify ename VARCHAR(32) NOT null; 

ALTER TABLE employees
modify ename VARCHAR(32) UNIQUE; 

start transaction;
SAVEPOINT sp1;

DELETE FROM employees;
SELECT *FROM employees;
ROLLBACK TO sp1;
SELECT *FROM employees;

---------------------------------------------
start transaction;
SAVEPOINT sp2;
TRUNCATE table employees;

SELECT *FROM employees;
ROLLBACK TO sp2;
SELECT *FROM employees;

=================================
class-7/8

how TO CREATE new USER IN Mysql
1.CMD
2.Workbench

CREATE USER 'new_user'@'localhost' 
IDENTIFIED BY 'password';


CREATE USER 'tiger'@'localhost' 
IDENTIFIED BY 'root123';



CREATE USER tiger@localhost 
IDENTIFIED BY root123;

how TO display list OF users;

SELECT DISTINCT USER FROM mysql.user;

mysql -utiger -proot123


how TO GRANT priviliges TO new user?


GRANT ALL PRIVILEGES ON *.* TO 'username'@'hostname';
FLUSH PRIVILEGES;

GRANT ALL PRIVILEGES ON *.* TO 'tiger'@'localhost';
FLUSH PRIVILEGES;

how TO REVOKE privilige IN Mysql?

REVOKE ALL PRIVILEGES, GRANT OPTION FROM 
'tiger'@'localhost';


=====================================
class 8
-------

find customers and their placed order details.
matched rows from both tables.
inner joint -

find all customer and their order details-including null values

find all orders and their associated customer details


mysql -uroot -proot
system cls
CREATE DATABASE db8;

USE db8;

CREATE TABLE customers(
c_id int,
c_name VARCHAR(32) NOT null,
c_loc VARCHAR(32),
PRIMARY KEY(c_id)
);

DESC customers;

CREATE TABLE orders(
o_id int,
details VARCHAR(32) NOT null,
amount INT NOT null,
c_id int,
status VARCHAR(32) DEFAULT 'open',
PRIMARY KEY(o_id),
FOREIGN KEY(c_id) REFERENCES customers(c_id)
);
DESC orders;


INSERT INTO customers
VALUES
(101,'Rahul','wayanad'),
(102,'Sonia','Amethi'),
(103,'Priya','Amethi'),
(104,'Amith','New Delhi'),
(105,'Modi','New Delhi');


INSERT INTO orders
VALUES
(10001,'Water Bottle',199,101,'delivered'),
(10002,'Marker Pen',299,101,'delivered'),
(10003,'Lenovo Mouse',399,101,'delivered'),
(10004,'Parker Pen',499,101,'delivered'),
(10005,'OG Movie',599,101,'delivered');

INSERT INTO orders
VALUES
(10006,'MedX Tablets',799,102,'In-Progress'),
(10007,'Bata sandles',899,102,'In-Progress');

INSERT INTO orders
VALUES
(10008,'Tata Cha',99,103,'In-Progress'),
(10009,'Water Bottles',199,103,'In-Progress'),
(10010,'Sandles',299,103,'In-Progress');


INSERT INTO orders
VALUES
(10011,'Pen -1',99,104,'Open'),
(10012,'Pen -2',199,104,'Open'),
(10013,'Pen -3',299,104,'Open'),
(10014,'Pen - 4',299,104,'Open'),
(10015,'Rolex Watch',1111299,104,'In-Progress');



SELECT *FROM 
customers,orders;


SELECT *FROM 
customers c,orders o
WHERE c.c_id = o.c_id;


=====================================
joins
INNER JOIN
----------
SELECT *FROM customers,orders;  -  75 rows

SELECT *FROM 
customers,orders
WHERE customers.c_id = orders.c_id;

SELECT *FROM
customers INNER JOIN orders
ON customers.c_id = orders.c_id;


SELECT *FROM
customers LEFT JOIN orders
ON customers.c_id = orders.c_id;


===========================================
MongoDB

how TO access mongoDB?
1.cmd/mongosh
2.GUI/mongoDB compass
3.program(java/js/py)
4.cloud ie mongo altas

cmd>mongosh
how TO clea mongodb cmd?
>cls

=============================
mongosh

USE dbtwo

db.createCollection('employees');

db.employees.insertMany([])

db.employees.find().COUNT();
db.employees.countDocuments()


db.employees.find({"gender":"Male"}).count()
db.employees.find({"gender":"Female"}).count()

MongoDB Operators?

db.employees.find({'gender':{'$nin':['Male','Female']}}).count()

db.dropDatabase()

USE dbtwo;
db.createCollection('employees');
db.employees.insertMany()

[
{"eid":101,"ename":"Rahul","esal":45000,"age":52,"gender":"Male"},
{"eid":102,"ename":"Sonia","esal":55000,"age":85,"gender":"Female"},
{"eid":103,"ename":"Priyanka","esal":65000,"age":45,"gender":"Female"},
{"eid":104,"ename":"Modi","esal":75000,"age":75,"gender":"Male"},
{"eid":101,"ename":"Amith","esal":85000,"age":65,"gender":"Male"}
]

display ALL employees their age more 50;
display ALL female employees;
display NO OF male employees;
display ALL employees their age more 50  AND salary more than 50000
display ALL employees their age more 50  or salary more than 50000

1.display ALL employees their age more 50;

SELECT *FROM employees
WHERE age>=50;

db.employees.find({"age":{"$gte":50}})
db.employees.find({"age":{"$gte":50}}).count()

2.display ALL female employees;

Mysql:
SELECT *FROM 
employees
WHERE gender ="Female";

MongoDB:

db.employees.find({"gender":"Female"})

3.display NO OF male employees;
Mysql:
SELECT COUNT(*) AS 'no_of_male_employees'
FROM employees
WHERE gender="Male";

mongoDB:
db.employees.find({"gender":"Male"}).count();


4.display ALL employees their age more 50  AND salary more than 50000

mysql:
SELECT *FROM
employees
WHERE age>=50 AND esal>=50000;

mongo db:

db.employees.find({})
db.employees.find({"$and":[]})
db.employees.find({"$and":[{},{}]})
db.employees.find({"$and":[{"age":{}},{"esal":{}}]})

db.employees.find({"$and":[{"age":{"$gte":50}},
                           {"esal":{"$gte":50000}}]})

5.display ALL employees their age more 50  or salary more than 50000


db.employees.find({"$or":[{"age":{"$gte":50}},
                           {"esal":{"$gte":50000}}]})
