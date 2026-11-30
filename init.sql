-- Nama: Anindya Danneswara Prayogi | NIM: 252410102077
CREATE DATABASE IF NOT EXISTS aegis_academic;
USE aegis_academic;

CREATE TABLE grades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nim VARCHAR(20) NOT NULL,
    course_code VARCHAR(15) NOT NULL,
    score DECIMAL(5,2) NOT NULL
);

INSERT INTO grades (nim, course_code, score) VALUES ('252410101001', 'IF301', 90.00);

CREATE USER 'aegis_app_user'@'%' IDENTIFIED BY 'AppUserPass2026!';
GRANT SELECT ON aegis_academic.grades TO 'aegis_app_user'@'%';
FLUSH PRIVILEGES;