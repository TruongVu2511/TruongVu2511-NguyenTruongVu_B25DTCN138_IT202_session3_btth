CREATE DATABASE products_management;
USE products_management;

create table products(
product_id varchar(10) primary key,
product_name varchar(50) ,
product_size varchar(5) ,
product_price int 
);
-- insert dữ liệu vào bảng 
insert into products(product_id, product_name, product_size, product_price)
values ('P01', 'Áo sơ mi trắng', 'L', 250000),
       ('P02', 'Quần Jean xanh', 'M', 400000),
       ('P03', 'Áo thun Basic', 'XL', 150000),
       ('P04', 'Áo hoodie', NULL, -200000);
       
-- Cập nhật gía P02 và cập nhật tất cả lên 10%
update products
set product_price = 400000
where product_id = 'P02';

update products
set product_price = product_price*1.1 ;

-- Xóa sản phẩm P03 
delete from products
where product_id = 'P03';

-- Xem toàn bộ sản phẩm
select * from products ;
-- In nhãn sản phẩm ( Tên và size)
select product_name, product_size
from products ;
-- Tìm sản phẩm giá lớn hơn 300000
select product_id,product_name,product_size,product_price
from products
where product_price > 300000 ;

