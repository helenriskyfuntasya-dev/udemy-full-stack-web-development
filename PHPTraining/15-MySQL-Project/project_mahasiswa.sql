-- 1. CREATE DATABASE

CREATE DATABASE kampus;

USE kampus;


-- 2. CREATE TABLE

CREATE TABLE mahasiswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    jurusan VARCHAR(100),
    umur INT,
    nilai INT,
    email VARCHAR(100)
);


-- 3. INSERT STATEMENTS

INSERT INTO mahasiswa (nama, jurusan, umur, nilai, email)
VALUES
('Andi', 'Informatika', 20, 85, 'andi@gmail.com'),
('Budi', 'Sistem Informasi', 21, 72, 'budi@gmail.com'),
('Citra', 'Informatika', 19, 91, NULL),
('Dinda', 'Teknik Komputer', 22, 68, 'dinda@gmail.com'),
('Eka', 'Informatika', 20, 88, 'eka@gmail.com');


-- 4. SELECT STATEMENTS

SELECT * FROM mahasiswa;

SELECT nama, jurusan
FROM mahasiswa;

SELECT nama, nilai
FROM mahasiswa;


-- 5. WHERE

SELECT *
FROM mahasiswa
WHERE jurusan = 'Informatika';

SELECT *
FROM mahasiswa
WHERE nilai > 80;


-- 6. LIMIT

SELECT *
FROM mahasiswa
LIMIT 3;


-- 7. IS NULL

SELECT *
FROM mahasiswa
WHERE email IS NULL;


-- 8. IS NOT NULL

SELECT *
FROM mahasiswa
WHERE email IS NOT NULL;


-- 9. LIKE

SELECT *
FROM mahasiswa
WHERE nama LIKE 'A%';

SELECT *
FROM mahasiswa
WHERE nama LIKE '%di%';


-- 10. ORDER BY

SELECT *
FROM mahasiswa
ORDER BY nilai ASC;

SELECT *
FROM mahasiswa
ORDER BY nilai DESC;


-- 11. ORDER BY + LIMIT

SELECT *
FROM mahasiswa
ORDER BY nilai DESC
LIMIT 3;


-- 12. UPDATE

UPDATE mahasiswa
SET nilai = 80
WHERE nama = 'Budi';


-- 13. UPDATE EMAIL

UPDATE mahasiswa
SET email = 'citra@gmail.com'
WHERE nama = 'Citra';


-- 14. DELETE

DELETE FROM mahasiswa
WHERE nama = 'Dinda';


-- 15. CHECK DATA

SELECT * FROM mahasiswa;


-- 16. DROP TABLE PRACTICE

CREATE TABLE test_table (
    id INT,
    nama VARCHAR(100)
);

DROP TABLE test_table;