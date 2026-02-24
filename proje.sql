/*
Proje: Kütüphane Yönetim Sistemi
Amaç: Veritabanı tasarımı ve SQL sorgulaması yapmayı proje üzerinde denemek.
*/

-- 1. TABLOLARIN OLUŞTURULMASI
DROP TABLE IF EXISTS OduncIslemleri;
DROP TABLE IF EXISTS Kitaplar;
DROP TABLE IF EXISTS Yazarlar;

CREATE TABLE Yazarlar (
    yazar_id INTEGER PRIMARY KEY,
    yazar_adi VARCHAR(100) NOT NULL,
    ulke VARCHAR(50)
);

CREATE TABLE Kitaplar (
    kitap_id INTEGER PRIMARY KEY,
    baslik VARCHAR(200) NOT NULL,
    yayin_yili INTEGER,
    yazar_id INTEGER,
    FOREIGN KEY (yazar_id) REFERENCES Yazarlar(yazar_id)
);

CREATE TABLE OduncIslemleri (
    islem_id INTEGER PRIMARY KEY,
    kitap_id INTEGER,
    uye_adi VARCHAR(100),
    odunc_tarihi DATE,
    teslim_tarihi DATE,
    FOREIGN KEY (kitap_id) REFERENCES Kitaplar(kitap_id)
);

-- 2. VERİ GİRİŞİ (SEED DATA)
INSERT INTO Yazarlar VALUES (1, 'Sabahattin Ali', 'Türkiye');
INSERT INTO Yazarlar VALUES (2, 'George Orwell', 'İngiltere');
INSERT INTO Yazarlar VALUES (3, 'Franz Kafka', 'Avusturya');

INSERT INTO Kitaplar VALUES (101, 'Kürk Mantolu Madonna', 1943, 1);
INSERT INTO Kitaplar VALUES (102, '1984', 1949, 2);
INSERT INTO Kitaplar VALUES (103, 'Hayvan Çiftliği', 1945, 2);
INSERT INTO Kitaplar VALUES (104, 'Dönüşüm', 1915, 3);

INSERT INTO OduncIslemleri VALUES (1, 101, 'Ahmet Yılmaz', '2024-01-10', '2024-01-20');
INSERT INTO OduncIslemleri VALUES (2, 102, 'Ayşe Demir', '2024-02-01', NULL);

-- 3. ANALİZ SORGULARI
SELECT k.baslik, y.yazar_adi 
FROM Kitaplar k
JOIN Yazarlar y ON k.yazar_id = y.yazar_id;

-- Teslim edilmeyen kitaplar
SELECT uye_adi, kitap_id 
FROM OduncIslemleri 
WHERE teslim_tarihi IS NULL;