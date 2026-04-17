create database shop_manager;
use shop_manager;
create table categories(
	category_id int primary key,
    category_name varchar(100) not null
);
create table products(
	product_id int primary key,
    product_name varchar(100) not null,
    price decimal(10,2),
    stock int default 0,
    category_id int,
    foreign key category_id references categories(category_id)
);
insert into categories (category_id, category_name)
value 
(1, 'Điện tử'),
(2, 'Thời trang');
insert into products (product_id, product_name, price, stock)
value 
(1, 'iphone 15', 2500000, 10),
(2, 'Samsung S23',  2000000, 5),
(3, 'Áo sơ mi nam', 500000, 50),
(4, 'Giày thể thao', 1200000, 20);
update products
set price = 26000000
where product_name = 'iphone 15';
update products
set stock = stock + 10;
delete from products
where product_id = 4;
delete from products
where price < 1000000;
select * from products;
select * from products where stock > 15;
select * from products where price between 1000000 and 25000000;
select * from products where product_name <> 'iphone 15' and stock > 0;
