create database users_adverts;

drop table users;

create table users
(date date,
user_id varchar(40),
view_adverts int);

select * from users;

#1.1
select distinct(user_id), date from users
where date between '2023-11-07' and '2023-11-15';

#1.2
select user_id, view_adverts
from users
order by view_adverts desc
limit 1;

#1.3
select date, avg(view_adverts) as view, count(distinct user_id) as unique_id
from users
group by date
having count(distinct user_id) > 500
order by view desc
limit 1;

#1.4
select user_id, count(distinct date) as LT
from users
group by user_id 
order by LT desc;

#1.5
select user_id, avg(view_adverts) as avg_view, count(distinct date) as activ_date
from users
group by user_id
having activ_date >= 5
order by avg_view desc;

#2
create database mini_project;

create table T_TAB1
(ID INT UNIQUE,
GOODS_TYPE VARCHAR (20),
QUANTITY INT,
AMOUNT INT,
SELLER_NAME VARCHAR (10)
);

select * from t_tab1;

insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (1, 'MOBILE PHONE', 2, 400000, 'MIKE');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (2, 'KEYBOARD', 1, 10000, 'MIKE');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (3, 'MOBILE PHONE', 1, 50000, 'JANE');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (4, 'MONITOR', 1, 110000, 'JOE');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (5, 'MONITOR', 2, 80000 , 'JANE');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (6, 'MOBILE PHONE', 1, 130000, 'JOE');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (7, 'MOBILE PHONE', 1, 60000, 'ANNA');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (8, 'PRINTER', 1, 90000, 'ANNA');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (9, 'KEYBOARD', 2, 10000, 'ANNA');
insert into t_tab1 (id, goods_type, QUANTITY, AMOUNT, SELLER_NAME) values (10, 'PRINTER',1, 80000, 'MIKE');

create table T_TAB2
(ID INT UNIQUE,
NAME VARCHAR (10),
SALARY INT,
AGE INT);

select * from t_tab2;

insert into t_tab2 values (1, 'ANNA', 110000, 27);
insert into t_tab2 values (2, 'JANE', 80000, 25);
insert into t_tab2 values (3, 'MIKE', 120000, 25);
insert into t_tab2 values (4, 'JOE', 70000, 24);
insert into t_tab2 values (5, 'RITA', 120000, 29);

#2.1
select distinct(goods_type), count(goods_type) as count_goods
from t_tab1
group by goods_type;

#2.2
select goods_type, count(QUANTITY), sum(AMOUNT) from t_tab1
where goods_type = 'MOBILE PHONE';

#2.3
select * from t_tab2
where salary > 100000;

select count(name) from t_tab2
where salary > 100000;

#2.4
select max(age), min(age), max(salary), min(salary) from t_tab2;

#2.5
select avg(quantity) from t_tab1
where goods_type = 'keyboard';

#2.6
select seller_name, sum(amount)
from t_tab1
group by seller_name;

#2.7
select t1.seller_name, t1.goods_type, t1.quantity, t1.amount, t2.salary, t2.age
from t_tab1 t1
join t_tab2 t2
on t1.seller_name = t2.name
where t1.seller_name = 'Mike';

#2.8
select t2.name, t2.age 
from t_tab2 t2
left join t_tab1 t1
on t2.name = t1.seller_name
where t1.seller_name is null;

select count(*) as count_seller
from t_tab2 t2
left join t_tab1 t1
on t2.name = t1.seller_name
where t1.seller_name is null;

#2.9
select name, salary
from t_tab2
where age < 26;

select count(name)
from t_tab2
where age < 26;

#2.10 вернет 0 строк  т.к. RITA нет в t_tab1
SELECT * FROM T_TAB1 t
JOIN T_TAB2 t2 ON t2.name = t.seller_name
WHERE t2.name = 'RITA';

