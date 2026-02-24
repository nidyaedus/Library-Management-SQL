# 📚 Kütüphane Yönetim Sistemi SQL Projesi

Bu proje, ilişkisel veritabanı tasarımı (RDBMS) ve SQL sorgulama becerilerini denemek amacıyla geliştirilmiştir. Bir kütüphanedeki kitap, yazar ve ödünç alma süreçlerini modeller.

## 🛠 Kullanılan Teknolojiler
- **Veritabanı:** SQLite
- **Araçlar:** SQLiteStudio
- **Dil:** SQL

## 📂 Veritabanı Yapısı
Proje 3 ana tablodan oluşmaktadır:
1. **Yazarlar:** Yazar bilgileri ve ülkeleri.
2. **Kitaplar:** Kitap bilgileri (Yazarlar tablosu ile ilişkilidir).
3. **OduncIslemleri:** Hangi üyenin hangi kitabı ne zaman aldığı bilgisi.

## 🔍 Temel Özellikler
- **Primary & Foreign Keys:** Tablolar arası veri bütünlüğü sağlandı.
- **JOIN İşlemleri:** Kitap ve yazar bilgileri birleştirilerek raporlandı.
- **Veri Analizi:** Teslim edilmeyen kitapların takibi için filtreleme sorguları yazıldı.
