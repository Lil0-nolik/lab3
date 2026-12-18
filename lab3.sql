--Нарушить ссылочную целостность данных
ALTER TABLE grafik DROP CONSTRAINT IF EXISTS bd;

INSERT INTO grafik (kod_pocht_otd, kod_otdela, den_nedeli, vrem_nac_rab, vrem_okon_rab, vrem_nac_per, vrem_okon_per)
VALUES (1, 99, 'Понедельник', '09:00', '18:00', '13:00', '14:00');

--Выполнить запрос с левосторонним соединением 
SELECT o.*, g.kod_pocht_otd, g.den_nedeli, g.vrem_nac_rab, g.vrem_okon_rab, g.vrem_nac_per, g.vrem_okon_per
FROM otdeli o
LEFT JOIN grafik g ON o.kod_otdela = g.kod_otdela;

--Выполнить запрос с правосторонним соединением
SELECT o.*, g.kod_pocht_otd, g.kod_otdela AS kod_otdela_v_grafike, g.den_nedeli, g.vrem_nac_rab, g.vrem_okon_rab, g.vrem_nac_per, g.vrem_okon_per
FROM otdeli o
RIGHT JOIN grafik g ON o.kod_otdela = g.kod_otdela;

--Выявить нарушение ссылочной целостности
SELECT g.*
FROM grafik g
LEFT JOIN otdeli o ON g.kod_otdela = o.kod_otdela
WHERE o.kod_otdela IS NULL;

--Восстановлегие целостности 
DELETE FROM grafik
WHERE kod_otdela NOT IN (SELECT kod_otdela FROM otdeli);

ALTER TABLE grafik
ADD CONSTRAINT bd
FOREIGN KEY (kod_otdela) REFERENCES otdeli (kod_otdela);