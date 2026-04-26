CREATE DATABASE Sklep_odziezowy;

USE Sklep_odziezowy;

CREATE TABLE Producenci (
    id_producenta INTEGER PRIMARY KEY AUTO_INCREMENT,
    nazwa_producenta VARCHAR(50) NOT NULL,
    adres_producenta VARCHAR(100) NOT NULL,
    nip_producenta CHAR(10) NOT NULL UNIQUE,
    data_podpisania_umowy DATE NOT NULL
);

CREATE TABLE Produkty (
	id_produktu INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_producenta INTEGER NOT NULL,
    nazwa_produktu VARCHAR(150) NOT NULL,
    opis_produktu TEXT,
    cena_netto_zakupu DECIMAL(10,2) NOT NULL,
    cena_brutto_zakupu DECIMAL(10,2) NOT NULL,
    cena_netto_sprzedazy DECIMAL(10,2) NOT NULL,
    cena_brutto_sprzedazy DECIMAL(10,2) NOT NULL,
    procent_vat_sprzedazy DECIMAL(5,2) NOT NULL
);

CREATE TABLE Zamówienia (
	id_zamówienia INTEGER PRIMARY KEY AUTO_INCREMENT,
	id_klienta INTEGER NOT NULL,
	id_produktu INTEGER NOT NULL,
    data_zamowienia DATE NOT NULL
    );

CREATE TABLE Klienci (
    id_klienta INTEGER PRIMARY KEY AUTO_INCREMENT,
    imie VARCHAR(30) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    adres VARCHAR(100) NOT NULL
);

ALTER TABLE Produkty
ADD CONSTRAINT fk_producent
FOREIGN KEY (id_producenta)
REFERENCES Producenci(id_producenta);

ALTER TABLE Zamówienia
ADD CONSTRAINT fk_produkt
FOREIGN KEY (id_produktu)
REFERENCES Produkty(id_produktu);

ALTER TABLE Zamówienia
ADD CONSTRAINT fk_klient
FOREIGN KEY (id_klienta)
REFERENCES Klienci(id_klienta);

INSERT INTO Producenci (nazwa_producenta, adres_producenta, nip_producenta, data_podpisania_umowy) 
VALUES 
('Herbapol', 'Polska, Lublin', '1111111111', '2021-02-10'),
('Twinings', 'Wielka Brytania, Londyn', '2222222222', '2020-05-15'),
('Lipton', 'Holandia, Rotterdam', '3333333333', '2019-07-20'),
('Dilmah', 'Sri Lanka, Colombo', '4444444444', '2022-01-05');

INSERT INTO Klienci (imie, nazwisko, adres) 
VALUES
('Jan', 'Kowalski', 'Poznań'),
('Anna', 'Nowak', 'Warszawa'),
('Piotr', 'Wiśniewski', 'Kraków'),
('Kasia', 'Wójcik', 'Gdańsk'),
('Marek', 'Kamiński', 'Wrocław'),
('Ewa', 'Lewandowska', 'Poznań'),
('Tomasz', 'Zieliński', 'Łódź'),
('Agnieszka', 'Szymańska', 'Lublin'),
('Paweł', 'Woźniak', 'Szczecin'),
('Magda', 'Dąbrowska', 'Katowice');

INSERT INTO Produkty (id_producenta, nazwa_produktu, opis_produktu, cena_netto_zakupu, cena_brutto_zakupu, cena_netto_sprzedazy, cena_brutto_sprzedazy, procent_vat_sprzedazy) 
VALUES
(1, 'Herbata czarna', 'Klasyczna czarna herbata', 10, 12.3, 18, 22.14, 23),
(1, 'Herbata malinowa', 'Owocowa herbata', 8, 9.84, 15, 18.45, 23),
(1, 'Herbata miętowa', 'Orzeźwiająca mięta', 7, 8.61, 14, 17.22, 23),
(1, 'Herbata lipowa', 'Na przeziębienie', 9, 11.07, 16, 19.68, 23),
(2, 'Earl Grey', 'Herbata z bergamotką', 12, 14.76, 22, 27.06, 23),
(2, 'English Breakfast', 'Mocna herbata', 11, 13.53, 20, 24.6, 23),
(2, 'Green Tea', 'Zielona herbata', 10, 12.3, 19, 23.37, 23),
(2, 'Lemon Tea', 'Z cytryną', 9, 11.07, 17, 20.91, 23),
(3, 'Lipton Yellow Label', 'Klasyczna', 8, 9.84, 15, 18.45, 23),
(3, 'Lipton Green', 'Zielona', 8, 9.84, 16, 19.68, 23),
(3, 'Lipton Peach', 'Brzoskwiniowa', 9, 11.07, 17, 20.91, 23),
(3, 'Lipton Forest Fruits', 'Leśne owoce', 9, 11.07, 17, 20.91, 23),
(4, 'Dilmah Premium', 'Ceylon tea', 13, 15.99, 24, 29.52, 23),
(4, 'Dilmah Green', 'Zielona premium', 12, 14.76, 23, 28.29, 23),
(4, 'Dilmah Jasmine', 'Jaśminowa', 11, 13.53, 22, 27.06, 23),
(4, 'Dilmah Mint', 'Miętowa premium', 10, 12.3, 20, 24.6, 23),
(1, 'Herbata pokrzywa', 'Ziołowa', 6, 7.38, 12, 14.76, 23),
(2, 'Herbata waniliowa', 'Aromatyczna', 10, 12.3, 19, 23.37, 23),
(3, 'Herbata imbirowa', 'Rozgrzewająca', 9, 11.07, 18, 22.14, 23),
(4, 'Herbata kokosowa', 'Egzotyczna', 11, 13.53, 21, 25.83, 23);

INSERT INTO Zamówienia (id_klienta, id_produktu, data_zamowienia) 
VALUES
(1, 1, '2024-02-01'),
(2, 5, '2024-02-02'),
(3, 10, '2024-02-03'),
(4, 3, '2024-02-04'),
(5, 7, '2024-02-05'),
(6, 12, '2024-02-06'),
(7, 15, '2024-02-07'),
(8, 2, '2024-02-08'),
(9, 18, '2024-02-09'),
(10, 20, '2024-02-10');

SELECT *
FROM Produkty
JOIN Producenci 
ON Produkty.id_producenta = Producenci.id_producenta
WHERE Producenci.id_producenta = 1
ORDER BY nazwa_produktu ASC;

SELECT AVG(cena_netto_sprzedazy) AS srednia_cena
FROM Produkty
WHERE id_producenta = 1;

SELECT
	nazwa_produktu,
    cena_brutto_sprzedazy,
    CASE 
        WHEN cena_brutto_sprzedazy <= (SELECT AVG(cena_brutto_sprzedazy) FROM Produkty WHERE id_producenta = 1) THEN 'Tanie'
        ELSE 'Drogie'
    END AS kategoria_ceny
FROM Produkty
WHERE id_producenta = 1;

SELECT DISTINCT p.nazwa_produktu
FROM Produkty p
JOIN Zamówienia z
ON p.id_produktu = z.id_produktu;

SELECT DISTINCT p.nazwa_produktu
FROM Produkty p
JOIN Zamówienia z
ON p.id_produktu = z.id_produktu
LIMIT 5;

SELECT SUM(p.cena_brutto_sprzedazy) AS laczna_wartosc_zamowien
FROM Zamówienia z
JOIN Produkty p
ON z.id_produktu = p.id_produktu;

SELECT 
    z.id_klienta,
    z.data_zamowienia,
    p.nazwa_produktu
FROM Zamówienia z
JOIN Produkty p
ON z.id_produktu = p.id_produktu
ORDER BY z.data_zamowienia ASC;

SELECT *
FROM Produkty;

SELECT *
FROM Produkty
WHERE 
    nazwa_produktu IS NULL
    OR opis_produktu IS NULL
    OR cena_netto_zakupu IS NULL
    OR cena_brutto_zakupu IS NULL
    OR cena_netto_sprzedazy IS NULL
    OR cena_brutto_sprzedazy IS NULL
    OR procent_vat_sprzedazy IS NULL;
    
SELECT p.nazwa_produktu, P.cena_brutto_sprzedazy
FROM Produkty p
JOIN Zamówienia z
ON p.id_produktu = z.id_produktu
GROUP BY p.id_produktu
ORDER BY COUNT(*) DESC
LIMIT 1;

SELECT 
    data_zamowienia,
    COUNT(*) AS liczba_zamowien
FROM Zamówienia
GROUP BY data_zamowienia
ORDER BY liczba_zamowien DESC
LIMIT 1;