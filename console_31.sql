create table customer (
                          customer_id  varchar(5) primary key not null ,
                          customer_full_name varchar(100)  not null ,
                          customer_email varchar(100) not null unique ,
                          customer_phone varchar(15) not null,
                          customer_address varchar(255) not null
);
create table room (
                      room_id varchar(5)  primary key not null ,
                      room_type varchar(50) not null,
                      room_price decimal(10,2) not null ,
                      room_status varchar(20) not null ,
                      room_area int not null
);
create table booking (
                         booking_id int primary key not null ,
                         customer_id varchar(5),
                         room_id varchar(5),
                         check_in_date date not null,
                         check_out_date date not null ,
                         total_amount decimal(10,2),
                         foreign key(customer_id)
                         references customer(customer_id),
                         foreign key (room_id)
                         references room(room_id)

);
create table payment (
                         payment_id int primary key not null ,
                         booking_id int,
                         FOREIGN KEY (booking_id)references booking(booking_id) ,
                         payment_method varchar(50) not null,
                         payment_date date not null ,
                         payment_amount decimal(10,2)
);
insert into customer(customer_id,customer_full_name,customer_email,customer_phone,customer_address)
values ('C001','nguyen anh tu', 'tu.nguyen@exmpple.com','0912345678','Hanoi, Vietnam'),
       ('C002','Tran Thi Mai', 'mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
       ('C003','Le Minh Hoang', 'hoang.le@example.com','0934567890','Danang, Vietnam'),
       ('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
       ('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam'),
       ('C006','Nguyen Thi Lan','lan.nguyen@example.com','0967890123','Quang Ninh, Vietnam'),
       ('C007','Bui Minh Tuan', 'tuan.bui@example.com','0978901234','Bac Giang, Vietnam'),
       ('C008','Pham Quang Hieu','hieu.pham@example.com','0989012345','Quang Nam, Vietnam'),
       ('C009','Le Thi Lan','lan.le@example.com','0990123456','Da Lat, Vietnam'),
       ('C010','Nguyen Thi Mai','mai.nguyen@example.com','0901234567','Can Tho, Vietnam');
insert into room(room_id, room_type, room_price, room_status,room_area)
values ('R001','Single','100.0','Available','25'),
       ('R002','Double','150.0','Booked','40'),
       ('R003','Suite','250.0','Available','60'),
       ('R004','Single','120.0','Booked','30'),
       ('R005','Double','160.0','Available','25');
insert into booking(booking_id, customer_id, room_id, check_in_date, check_out_date)
values (1,'C001','R001','2025-03-01','2025-03-05'),
       (2,'C002','R002','2025-03-02','2025-03-06'),
       (3,'C003','R003','2025-03-03','2025-03-07'),
       (4,'C004','R004','2025-03-04','2025-03-08'),
       (5,'C005','R005','2025-03-05','2025-03-09'),
       (6,'C006','R001','2025-03-06','2025-03-10'),
       (7,'C007','R002','2025-03-07','2025-03-11'),
       (8,'C008','R003','2025-03-08','2025-03-12'),
       (9,'C009','R004','2025-03-09','2025-03-13'),
       (10,'C010','R005','2025-03-10','2025-03-14');
insert into payment(payment_id, booking_id, payment_method, payment_date, payment_amount)
values ('1','1','Cash','2025-03-05','400.0'),
       ('2','2','Credit Card','2025-03-06','600.0'),
       ('3','3','Bank Transfer','2025-03-07','1000.0'),
       ('4','4','Credit Card','2025-03-08','480.0'),
       ('5','5','Cash','2025-03-09','800.0'),
       ('6','6','Credit Card','2025-03-10','400.0'),
       ('7','7','Cash','2025-03-11','600.0'),
       ('8','8','Credit Card','2025-03-12','1000.0'),
       ('9','9','Bank Transfer','2025-03-13','480.0'),
       ('10','10','Credit Card','2025-03-10','800.0');
select * from customer;
select * from room;
select * from booking;
select * from payment;
--Cập nhật dữ liệu
update booking b
set total_amount = r.room_price * (b.check_out_date - b.check_in_date)
from room r
where b.room_id = r.room_id
and r.room_status = 'Booked'
and b.check_in_date < current_date;
--Xóa dữ liệu
delete from payment
where payment_method = 'Cash'
and payment_amount < 500;
--PHẦN 2: Truy vấn dữ liệu
select * from customer
order by customer_full_name ;
-- Lấy thông tin các phòng khách sạn gồm mã phòng, loại phòng, giá phòng và diện tích phòng, sắp xếp theo giá phòng giảm dần.
select room_id, room_type, room_price, room_area
from room
order by room_price desc ;
--Lấy thông tin khách hàng và phòng khách sạn đã đặt, gồm mã khách hàng, họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng
select c.customer_id , c.customer_full_name, b.room_id, b.check_in_date, b.check_out_date
from customer c
join booking b on c.customer_id = b.customer_id;
--Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên khách hàng, phương thức thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán giảm dần.
select c.customer_id , c.customer_full_name , p.payment_method, p.payment_amount
from customer c
join booking b on c.customer_id = b.customer_id
join payment p on b.booking_id = p.booking_id
order by p.payment_amount desc ;
--Lấy thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng.
select * from customer
order by customer_full_name
offset 1 limit 3;
--ấy danh sách khách hàng đã đặt ít nhất 2 phòng và có tổng số tiền thanh toán trên 1000, gồm mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt.
select c.customer_id,c.customer_full_name, count(*) as so_phong
from customer c
join booking b on c.customer_id = b.customer_id
join payment p on b.booking_id = p.booking_id
group by c.customer_id
having count(*) >= 2 and sum(p.payment_amount) > 1000;
---Lấy danh sách các phòng có tổng số tiền thanh toán dưới 1000 và có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và tổng số tiền thanh toán.
select r.room_id ,r.room_type , r.room_price, sum(p.payment_amount) as tong
from room r
join booking b on r.room_id = b.room_id
join payment p on b.booking_id = p.booking_id
group by r.room_id
having sum(p.payment_amount) < 1000
and count(distinct  b.customer_id) >= 3;
-- Lấy danh sách các khách hàng có tổng số tiền thanh toán lớn hơn 1000, gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền thanh toán.
select c.customer_id, c.customer_full_name, b.room_id  , sum(p.payment_amount) as tong_tien
from customer c
         join booking b on c.customer_id = b.customer_id
         join payment p on b.booking_id = p.booking_id
group by c.customer_id, b.room_id
having sum(p.payment_amount) > 1000;
--Lấy danh sách các khách hàng Mmã KH, Họ tên, Email, SĐT) có họ tên chứa chữ "Minh" hoặc địa chỉ (address) ở "Hanoi". Sắp xếp kết quả theo họ tên tăng dần
select *
from customer
where customer_full_name like '%minh %'
or customer_address like '%HaNoi%'
order by customer_full_name;
-- Lấy danh sách tất cả các phòng (Mã phòng, Loại phòng, Giá), sắp xếp theo giá phòng giảm dần. Hiển thị 5 phòng tiếp theo sau 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang có 5 phòng)
select room_id , room_type, room_price
from room
order by room_type desc
offset 5 limit 5;
--PHẦN 3: Tạo View
-- Hãy tạo một view để lấy thông tin các phòng và khách hàng đã đặt, với điều kiện ngày nhận phòng nhỏ hơn ngày 2025-03-10. Cần hiển thị các thông tin sau: Mã phòng, Loại phòng, Mã khách hàng, họ tên khách hàng
create view  view_booking_before_10 as
    select  r.room_id , r.room_type, c.customer_id , c.customer_full_name
from room r
join booking b on r.room_id = b.room_id
join customer c on b.customer_id = c.customer_id
where b.check_in_date < '2025-03-10';
--Hãy tạo một view để lấy thông tin khách hàng và phòng đã đặt, với điều kiện diện tích phòng lớn hơn 30 m². Cần hiển thị các thông tin sau: Mã khách hàng, Họ tên khách hàng, Mã phòng, Diện tích phòng
create view view_room_area as
    select c.customer_id, c.customer_full_name, r.room_id, r.room_area
from customer c
join booking b on c.customer_id = b.customer_id
join room r on r.room_id = b.room_id
where r.room_area > 30;
--PHẦN 4: Tạo Trigger
--Hãy tạo một trigger check_insert_booking để kiểm tra dữ liệu mối khi chèn vào bảng Booking. Kiểm tra nếu ngày đặt phòng mà sau ngày trả phòng thì thông báo lỗi với nội dung “Ngày đặt phòng không thể sau ngày trả phòng được !” và hủy thao tác chèn dữ liệu vào bảng.
create or replace function check_booking_date()
returns trigger as $$
    begin
        if new.check_in_date > new.check_out_date then
            raise exception'ngay dat phong khong the sau ngay tra phong';
        end if;
        return new;
    end;
    $$ language plpgsql;
create trigger check_insert_booking
    before insert on booking
    for each row
    execute function
   check_booking_date();
--Hãy tạo một trigger có tên là update_room_status_on_booking để tự động cập nhật trạng thái phòng thành "Booked" khi một phòng được đặt (khi có bản ghi được INSERT vào bảng Booking).
create or replace function update_room_status()
returns trigger as $$
    begin
        update room
        set room_status = 'Booked'
        where room_id = new.room_id;
        return new;
    end;
    $$ language plpgsql;
create trigger update_room_status_on_booking
    after insert on booking
    for each row
    execute function
update_room_status();
--PHẦN 5: Tạo Store Procedure
create or replace procedure add_customer (
    p_id varchar,
    p_name varchar,
    p_email varchar,
    p_phone varchar,
    p_address varchar

)
language plpgsql
as $$
    begin
        insert into customer
        values (p_id, p_name,p_name, p_phone,p_address);
    end;
    $$;














