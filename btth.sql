CREATE DATABASE dtb_ss2;
USE dtb_ss2;
CREATE TABLE books (
	book_id CHAR(5) PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    quanlity INT NOT NULL CHECK(quanlity >=0),
    rental_price DECIMAL(10,2) DEFAULT 5000
);
ALTER TABLE books
ADD COLUMN date_input DATE;
CREATE TABLE borrow_book(
	borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id CHAR(5),
    borrow_date DATE DEFAULT(CURRENT_DATE),
    CONSTRAINT FOREIGN KEY (book_id) REFERENCES books(book_id)
);
-- xoa cot 
ALTER TABLE books
DROP COLUMN date_input;

-- chinh sua cot 
ALTER TABLE books
MODIFY COLUMN quanlity double;

-- chinh su kieu du lieu cho cot borrow_book thanh DATETIME
-- DEFAULT mac dinh lay ngay thang nam gio phut giay
ALTER TABLE borrow_book 
MODIFY COLUMN borrow_date DATETIME DEFAULT(CURRENT_TIMESTAMP);

-- TIM HIEU CU PHAP DUNG DE THAY DOI TEN CUA COT 
-- TIM HIEU CU PHAP DUNG DE THAY DOI GIA TRI MAC DINH(DEFAULT)
-- CAP NHAT LAI TEN COT BOOK_NAME --> TITLE GIU NGUYEN KIEU DU LIEU
-- THAY DOI GIA TRI MAC DINH CUA RENTAL_PRICE THANH 10000

-- THAY DOI TEN CUA COT
ALTER TABLE books 
RENAME COLUMN book_name TO title;

-- THAY DOI GIA TRI MAC DINH
ALTER TABLE books
ALTER COLUMN rental_price SET DEFAULT 10000;
