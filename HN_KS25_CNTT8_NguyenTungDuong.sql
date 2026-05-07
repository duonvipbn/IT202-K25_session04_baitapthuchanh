create database ShopManager;
use ShopManager;

create table Categories(
	category_id int primary key auto_increment,
    category_name char(50) unique not null
);

create table Products(
	product_id int primary key auto_increment,
    product_name char(50) unique not null,
    price int not null default 0 ,
    stock int not null default 0,
    category_id int,
    constraint cs_category_id foreign key (category_id) references Categories(category_id)
);

insert into Categories(category_name)  values
('Điện tử'),
('Thời trang');

insert into Products(product_name, price, stock, category_id)  values
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Ao so mi nam', 500000, 50, 2),
('Giay the thao', 1200000, 20, 2);

update Products
set price = 26000000
where product_name = 'iPhone 15';

update Products
set stock = stock + 10
where category_id = 1;

delete from Products
where product_id = 4;

delete from products
where price < 1000000;

select * from Products;
select * from Categories;

-- select * from Categories where ;

select product_id, product_name, price
from Products;

select max(price), min(price), avg(price), sum(price)
from Products;

