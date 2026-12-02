-- ZADANIE 1

ALTER TABLE zadanie
DROP FOREIGN KEY zadanie_ibfk_1;

ALTER TABLE projekt
DROP FOREIGN KEY fk_menadzer_projektu;


ALTER TABLE pracownik
MODIFY id_pracownika INT NOT NULL;

ALTER TABLE pracownik
DROP PRIMARY KEY; 

ALTER TABLE pracownik
ADD PRIMARY KEY (id_pracownika);

ALTER TABLE pracownik
MODIFY id_pracownika INT AUTO_INCREMENT;

ALTER TABLE zadanie
ADD CONSTRAINT fk_zadanie_pracownik
FOREIGN KEY (pracownik) REFERENCES pracownik(id_pracownika)
ON DELETE SET NULL;

ALTER TABLE projekt
ADD CONSTRAINT fk_menadzer_projektu
FOREIGN KEY (menadzer_projektu) 
REFERENCES pracownik(id_pracownika);


-- ZADANIE 2

ALTER TABLE zadanie
ADD godziny_szacowane INT DEFAULT 8;

UPDATE zadanie
SET godziny_szacowane = 4
WHERE id_zadania = 1;

UPDATE zadanie
SET godziny_szacowane = 12
WHERE id_zadania = 2;

UPDATE zadanie
SET godziny_szacowane = 16
WHERE id_zadania = 3;

SELECT * FROM zadanie;

ALTER TABLE zadanie
ALTER COLUMN godziny_szacowane SET DEFAULT 6;


INSERT INTO zadanie (nazwa_zadania, priorytet, opis)
VALUES ('Testowe zadanie', 
		'normalny', 
		'Sprawdzenie wartosci domyslnej');
        
DELETE FROM zadanie
WHERE id_zadania = 4;

-- ZADANIE 3

ALTER TABLE projekt
ADD opis_kratki VARCHAR(50) NULL;

ALTER TABLE projekt
MODIFY opis_kratki VARCHAR(200) NULL;

SELECT * FROM projekt;

UPDATE projekt
SET opis_kratki = 'MVP'
WHERE id_projektu = 1;

UPDATE projekt
SET opis_kratki = 'Pilne wdrozenie'
WHERE id_projektu = 2;

ALTER TABLE projekt
DROP COLUMN opis_kratki;

-- ZADANIE 4

ALTER TABLE zadanie
DROP FOREIGN KEY fk_zadanie_projekt;

ALTER TABLE zadanie
ADD CONSTRAINT fk_zadanie_projekt
FOREIGN KEY (projekt)
REFERENCES projekt(id_projektu)
ON DELETE SET NULL;

DELETE FROM projekt
WHERE id_projektu = 2;

SELECT * FROM zadanie;
SELECT * FROM projekt;



