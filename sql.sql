create table students(
id serial primary key,
ad varchar(100) not null,
soyad varchar(100) not null,
telefon_numarasi varchar(50)
);

create table teachers(
id serial primary key,
ad varchar(100) not null,
soyad varchar(100) not null,
email varchar(150) unique,
salary numeric(15,2) default 1000 check(salary>=0),
count_lesson int,
branch varchar(100) not null,
created_at timestamp default current_timestamp
);


-- Veri ekleme
-- insert into tablo_adı(kolon1,kolon2,...) values(deger1, deger2,...)
insert into students(ad,soyad,telefon_numarasi) values('Buse','Doğan','05379965414');


insert into students(ad,soyad) values('Ömer','Doğan');

-- Çoklu ekleme

insert into students(ad, soyad, telefon_numarasi) values
('Elif Melike','Özçay','05378834177'),
('Dila Yeliz','Yıldırım',null),
('Ömer Faruk','Polat',null),
('Selim','Doğan',null),
('Sevcan','Arığ',null)

insert into teachers(ad, soyad, email,salary,count_lesson,branch) values
('Sadullah Mert','Bastacı','sadullah@gmail.com',155000,3,'SPSS')


insert into teachers(ad, soyad, email,count_lesson,branch) values
('Sadullah Mert 1','Bastacı','sadullah1@gmail.com',3,'SPSS')


-- select kolon1, kolon2, kolon3, ...from tablo_adi;

select ad, soyad, telefon_numarasi, id from students;

-- tüm kolonlarıyla birlikte ilk 5 kayıt listelensin
select * from students limit 5;

select * from teachers;
insert into teachers(ad, soyad,email,salary,count_lesson,branch) values
('Özlem','Engin Sağır','ozlem@gmail.com','200000','1','Frontend Development'),
('Fatih Mehmet','Sağır','fese@gmail.com','300000','3','Fullstack Development'),
('Ayşe','Fatma','ayse@gmail.com','300000','3','Fullstack Development')

insert into teachers(ad, soyad,email,salary,count_lesson,branch) values
('Furkan','Yurt','furkanyurt@gmail.com','100000','5','Industrial Engineering'),
('Gizem','Bayındır','gizem@gmail.com','150000','4','Ai Engineering'),
('Zehra','Özdemir','zehra@gmail.com','125000.75','2','QA Engineering'),
('Yasin','Yıldırım','yasin@gmail.com','175000','6','Data Scientist');

insert into teachers(ad, soyad,email,salary,count_lesson,branch) values
('Ali','Veli','aliveli@hotmail.com','100000','5','Backend Development')

select ad as "Ad",
soyad as "Soyad",
email as "Email",
salary as "Maaş",
count_lesson as "Ders_Sayisi",
branch as "Brans",
created_at as "Olusturma_Tarihi"
from teachers;

--Filtreleme işlemleri
--select kolonlar from tablo_adı where kolon_adı koşul

--Karşılaştırma operatörleri
-- >, < ,>= ,<= ,!=

-- öğretmenler tablosu içinde maaşı 80000den fazla olanları getir
select * from teachers where salary > 100000;

-- öğretmenler tablosu içinde branşı frontend development olan öğretmenler
select * from teachers where branch = 'Frontend'

-- öğretmenler tablosu içinde branşı SPSS dışındaki tüm öğretmenleri getir
select * from teachers where branch != 'SPSS'
select * from teachers where branch <> 'SPSS'

-- öğretmenler tablosu içinde 2den fazla ders veren öğretmenlerin şu formatta çıktısını getir
-- Tam Adı, Ders Sayısı, Maaş
select
concat(ad,' ',soyad) as "Tam adı",
count_lesson as "Ders Sayısı",
salary as "Maaş"
from teachers where count_lesson > 2;

-- IN, ILIKE, LIKE komutları

-- Branşları frontend, Data Scientist,Ai Engineering olan öğretmenleri listeleyin
select * from teachers where branch in ('Frontend','Data Scientist','Ai Engineering');

-- branşları development ile biten tüm öğretmenleri listeleyiniz
-- a ile başlıyorsa 'a%'
-- b ile bitiyorsa '%b'
-- c herhangi bir yerinde varsa '%c%'
-- like: büyük küçük harf duyarlıdır
-- ilike: büyük küçük harf duyarsızdır

select * from teachers where branch ilike '%development'

-- email alanları gmail ile bitenleri listeleyiniz

select * from teachers where email ilike '%gmail.com'

-- isim alanında metnin herhangi bir yerinde öz kelimesi geçen tüm öğretmenleri listeleyiniz

select * from teachers where ad ilike '%as%';

select concat(ad,' ',soyad) as "Tam ad",
salary,
branch from teachers where concat(ad,' ',soyad) ilike '%as%';

select * from teachers where ad ilike '%as%' or soyad ilike '%as%';

-- between komutu
-- maaş aralığı 100000 ile 200000 arasındaki öğretmenleri getir

select * from teachers where salary between 100000 and 200000;

--maaş aralığı 100000 ile 200000 arasındaki ve branşı frontend olan öğretmmenleri getir
select * from teachers where (salary between 100000 and 200000) and (branch = 'Frontend');

select * from teachers where (salary between 100000 and 200000) or (branch = 'Frontend');

-- mantıksal operatörler
-- and or not

-- emaili içinde herhangi bir yerinde 'en' geçen veya (1. koşul)
-- maaş aralığı 55000 ile 100000 arasında olan ve (2. koşul) ders sayısı 2den fazla olan

select * from teachers where (email like '%as%') or ((salary between 55000 and 100000) and count_lesson > 2)

-- branşı spss olmayan öğretmenleri listele

select * from teachers where not branch = 'SPSS'

select * from students;

-- telefon numarası olmayan öğrencileri getir

select * from students where not telefon_numarasi is null

create table lessons(
id serial primary key,
name varchar(100) unique not null
);

insert into lessons(name) values('Fizik'),
('Kimya'),('Biyoloji'),('Web Programlama'),('Mobil Programlama'),('Selamm'),('Merhaba');

select * from lessons;

-- Silme
-- Delete from tablo_adı koşul. (tablo içindeki tüm verileri siler eğer filtre yoksa)

delete from lessons;

-- tabloyu tamamen silme
drop table lessons;

-- tablo içini tamamen boşaltır
truncate lessons;

-- dersler tablosundan merhaba dersini siliniz
delete from lessons where name = 'Merhaba';

-- öğrenciler tablosundan özlem adındaki öğrenciyi sil
delete from students where id = 13;

-- güncelleme işlemler
-- update tablo_adı set kolon1 = değer1, kolon2 = değer2 koşul

update students set ad = 'Güncellendi', soyad = 'Yeni soyad'
select * from students

truncate students;

update students set ad = 'Fatih', telefon_numarasi = '0557554765'
where id = 11

-- Alter table
-- Tablonun yapısını güncelleme
-- alter table tablo_Adı yapılacak işlem

select * from lessons;

-- Kolon ekleme
-- dersler tablosu içinde aktiflik kolonu olsun, max öğrenci sayılarını da tutan bilgiler içersin.

alter table lessons
add column aktif boolean default true,
add column max_student_count int;

-- Kolon silme işlemleri
-- öğrenciler tablosundan telefon_numarasi kolonunu sil

alter table students
drop column telefon_numarasi

-- Kolon ismi güncelleme

alter table teachers
rename column salary to maas

-- Kolon tipi güncelleme
-- count_lesson kolonunun tipi float olsun

alter table teachers
alter column count_lesson type float

-- kısıt kaldırma
alter table lessons
drop constraint lessons_name_key

create table clubs(
id serial primary key,
name varchar(100) not null,
description TEXT
);

select * from clubs;

-- uniqe ekleme
alter table clubs
add constraint uniqe_name_check unique(name);




