use homework_ss6;

create table hotels_2(
	hotel_id 			int primary key,
    hotel_name			varchar(255) not null
);

create table rooms(
	room_id				int primary key,
	hotel_id			int,
    room_name			varchar(255) not null,
    price_per_night		decimal(19,4) not null,
    
    constraint fk_tx_hotel2
    foreign key (hotel_id) references hotels_2(hotel_id),
    
    constraint chk_tx_price
    check (price_per_night > 0)
);

insert into hotels_2 (hotel_id, hotel_name)
values
	(1, 'Sunrise Hotel'),
	(2, 'Ocean View Hotel'),
	(3, 'Mountain Retreat'),
	(4, 'City Center Hotel'),
	(5, 'Riverside Hotel');

insert into rooms (room_id, hotel_id, room_name, price_per_night) 
values
	-- Hotel 1
	(1, 1, 'Standard Room', 50.0000),
	(2, 1, 'Deluxe Room', 80.0000),
	-- Hotel 2
	(3, 2, 'Standard Room', 60.0000),
	(4, 2, 'Sea View Room', 120.0000),
	-- Hotel 3
	(5, 3, 'Mountain View Room', 90.0000),
	(6, 3, 'Suite Room', 150.0000),
	-- Hotel 4
	(7, 4, 'Single Room', 40.0000),
	(8, 4, 'Double Room', 70.0000),
	-- Hotel 5
	(9, 5, 'Family Room', 110.0000),
	(10, 5, 'Presidential Suite', 300.0000);
    
select * from hotels_2 h
join rooms r on h.hotel_id = r.hotel_id;

-- code sau khi thêm cột vào group by để không báo lỗi
select 
	h.hotel_id				as 'Mã Khách Sạn',
    r.room_name				as 'Tên Phòng',
    min(r.price_per_night)	as 'Giá tiền mỗi đêm'
from hotels_2 h
join rooms r on h.hotel_id = r.hotel_id
group by h.hotel_id, r.room_name;

-- còn đây là đoạn code sửa để chạy đúng theo cách đang làm của bài là trả ra tên khách sạn + phòng có giá rẻ nhất
SELECT 
    h.hotel_id              AS 'Mã Khách Sạn',
    h.hotel_name            AS 'Tên Khách Sạn',
    r.room_name             AS 'Tên Phòng',
    r.price_per_night       AS 'Giá tiền mỗi đêm'
FROM hotels_2 h
JOIN rooms r ON h.hotel_id = r.hotel_id
WHERE r.price_per_night = (
    SELECT MIN(r2.price_per_night)
    FROM rooms r2
    WHERE r2.hotel_id = h.hotel_id
);

-- lỗi ban đầu là khai báo trên select nhưng ở group by lại không có
-- cách sửa: chỉ cần thêm room_name vào group by