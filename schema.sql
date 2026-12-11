YªçŠx³±×œ•ªÞw­…Ê'²Û¬zW­~Šëy«,Š	ÚnW¯j¸šnW¬#Projeto Melvin Pires e Alex Filho
Use Lab;


CREATE TABLE g1_docentes (
    doc_id INT NOT NULL AUTO_INCREMENT,
    doc_nome VARCHAR(60) NOT NULL,
    doc_email VARCHAR(60) NOT NULL UNIQUE,
    doc_dep_id INT NOT NULL,
    PRIMARY KEY (doc_id),
    CONSTRAINT fk_docentes_departamentos FOREIGN KEY (doc_dep_id) 
        REFERENCES departamentos(dep_id) 
        ON DELETE restrict ON UPDATE restrict
);



CREATE TABLE g1_lecionacoes (
    lec_id INT NOT NULL AUTO_INCREMENT,
    lec_doc_id INT NOT NULL,
    lec_pla_cur_id INT NOT NULL,
    lec_pla_dis_id INT NOT NULL,
    lec_ano_letivo VARCHAR(9) NOT NULL,
    lec_turno VARCHAR(15) NOT NULL DEFAULT 'diurno',
    lec_horas_semanais INT NOT NULL DEFAULT 2 CHECK (lec_horas_semanais > 0 AND lec_horas_semanais <= 20),
    PRIMARY KEY (lec_id),
    CONSTRAINT fk_lecionacoes_docentes FOREIGN KEY (lec_doc_id) 
        REFERENCES g1_docentes(doc_id) 
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_lecionacoes_planoestudos FOREIGN KEY (lec_pla_cur_id, lec_pla_dis_id) 
        REFERENCES planoestudos(pla_cur_id, pla_dis_id) 
        ON DELETE RESTRICT ON UPDATE RESTRICT
);



INSERT INTO g1_docentes (doc_nome, doc_email, doc_dep_id) VALUES
('Docente 01', 'docente01@example.test', 1),
('Docente 02', 'docente02@example.test', 1),
('Docente 03', 'docente03@example.test', 2),
('Docente 04', 'docente04@example.test', 3),
('Docente 05', 'docente05@example.test', 1),
('Docente 06', 'docente06@example.test', 2),
('Docente 07', 'docente07@example.test', 3),
('Docente 08', 'docente08@example.test', 1),
('Docente 09', 'docente09@example.test', 2),
('Docente 10', 'docente10@example.test', 1);
SELECT * FROM g1_docentes;

INSERT INTO g1_lecionacoes (lec_doc_id, lec_pla_cur_id, lec_pla_dis_id, lec_ano_letivo, lec_turno, lec_horas_semanais) VALUES
(1, 1, 1, '2025/2026', 'diurno', 4),
(1, 1, 4, '2025/2026', 'diurno', 3),
(2, 2, 1, '2025/2026', 'pÃ³s-laboral', 3),
(2, 2, 4, '2025/2026', 'diurno', 2),
(3, 2, 8, '2025/2026', 'diurno', 2),
(3, 2, 10, '2025/2026', 'diurno', 3),
(4, 1, 11, '2025/2026', 'diurno', 4),
(4, 3, 12, '2025/2026', 'diurno', 4),
(5, 1, 2, '2025/2026', 'diurno', 2),
(5, 1, 7, '2025/2026', 'pÃ³s-laboral', 2),
(6, 3, 1, '2025/2026', 'diurno', 3),
(6, 3, 11, '2025/2026', 'diurno', 4),
(7, 4, 12, '2025/2026', 'diurno', 3),
(7, 4, 11, '2025/2026', 'pÃ³s-laboral', 3),
(8, 1, 3, '2025/2026', 'diurno', 2),
(8, 1, 5, '2025/2026', 'diurno', 2),
(9, 2, 9, '2025/2026', 'diurno', 2),
(9, 2, 11, '2025/2026', 'pÃ³s-laboral', 2);

SELECT * FROM g1_lecionacoes;





