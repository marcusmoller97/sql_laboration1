DROP DATABASE bookstore;
CREATE DATABASE bookstore;
USE bookstore;
DROP TABLE IF EXISTS author;
DROP TABLE IF EXISTS book;
DROP TABLE IF EXISTS language;
DROP TABLE IF EXISTS bookstore;
DROP TABLE IF EXISTS inventory;
DROP VIEW IF EXISTS total_author_book_value;

DROP USER IF EXISTS 'bookstore_dev'@'localhost';
DROP USER IF EXISTS 'bookstore_web'@'localhost';

CREATE TABLE author
(
    id         INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(255) NOT NULL,
    last_name  VARCHAR(255) NOT NULL,
    birth_date DATE
);

CREATE table language
(
    id   INT PRIMARY KEY AUTO_INCREMENT,
    code VARCHAR(2) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE book
(
    isbn             CHAR(13) PRIMARY KEY,
    title            VARCHAR(255) NOT NULL,
    language_id      INT NOT NULL,
    price            DECIMAL(10, 2),
    publication_date DATE,
    author_id        INT,
    FOREIGN KEY (author_id) REFERENCES author (id),
    FOREIGN KEY (language_id) REFERENCES language (id)
);

CREATE TABLE bookstore
(
    store_id INT PRIMARY KEY AUTO_INCREMENT,
    name     VARCHAR(255),
    city     VARCHAR(255)
);

CREATE TABLE inventory
(
    store_id INT         NOT NULL,
    isbn     CHAR(13) NOT NULL,
    amount   INT,
    CONSTRAINT FOREIGN KEY (store_id) REFERENCES bookstore (store_id),
    CONSTRAINT FOREIGN KEY (isbn) REFERENCES book (isbn)
);

INSERT INTO author (first_name, last_name, birth_date)
VALUES ('Astrid', 'Lindgren', '1907-11-14');
INSERT INTO author (first_name, last_name, birth_date)
VALUES ('Fredrik', 'Backman', '1981-06-02');
INSERT INTO author (first_name, last_name, birth_date)
VALUES ('Karin', 'Smirnoff', '1964-09-24');

INSERT INTO language (code, name)
VALUES ('en', 'Engelska');
INSERT INTO language (code, name)
VALUES ('sv', 'Svenska');

INSERT INTO bookstore (name, city)
VALUES ('Stockholm Bokhandel', 'Stockholm'),
       ('Umeå Bokhandel', 'Umeå'),
       ('Göteborg Bokhandel', 'Göteborg');

INSERT INTO book (isbn, title, language_id, price, publication_date, author_id)
VALUES ('9789129658366', 'Pippi Långstrump', 2, 129.00, '1945-11-24', 1),
       ('9789129723958', 'Bröderna Lejonhjärta', 2, 149.00, '1973-10-01', 1),
       ('9789189057162', 'En man som heter Ove', 2, 189.00, '2012-08-27', 2),
       ('9789137155044', 'Vargarna från evighetens skog', 2, 229.00, '2023-02-10', 3),
       ('9780141036144', 'A Man Called Ove', 1, 179.00, '2015-07-03', 2);

INSERT INTO inventory (store_id, isbn, amount)
VALUES
-- Stockholm
(1, '9789129658366', 8),
(1, '9789129723958', 5),
(1, '9789189057162', 12),

-- Umeå
(2, '9789129658366', 3),
(2, '9789137155044', 7),

-- Göteborg
(3, '9789189057162', 4),
(3, '9780141036144', 9);

CREATE VIEW total_author_book_value AS
SELECT CONCAT(a.first_name, ' ', a.last_name)                    AS name,
       CONCAT(TIMESTAMPDIFF(YEAR, birth_date, CURDATE()), ' år') AS age,
       CONCAT(COUNT(DISTINCT b.title), ' st')                    AS book_title_count,
       CONCAT(COALESCE(SUM(i.amount * b.price), 0), ' kr')       AS total_price
FROM author a
         LEFT JOIN book b ON a.id = b.author_id
         LEFT JOIN inventory i ON i.isbn = b.isbn
GROUP BY a.id;

-- SELECT * FROM total_author_book_value;

CREATE USER IF NOT EXISTS 'bookstore_dev'@'localhost' IDENTIFIED BY 'dev123';
CREATE USER IF NOT EXISTS 'bookstore_web'@'localhost' IDENTIFIED  BY 'web123';

GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER ON bookstore.* TO 'bookstore_dev'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON bookstore.* TO 'bookstore_web'@'localhost';

FLUSH PRIVILEGES;

-- Check privileges, uncomment to see
-- SHOW GRANTS FOR 'bookstore_dev'@'localhost';
-- SHOW GRANTS FOR 'bookstore_web'@'localhost';