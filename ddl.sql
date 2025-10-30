-- ======================================================
-- SCRIPT DE CRIACAO DAS TABELAS (DDL) - MySQL
-- ======================================================

-- --
-- QUESTAO 8: DIMENSOES
-- --

-- a) Dimensão Calendário
CREATE TABLE IF NOT EXISTS DIM_CALENDARIO (
    data DATE NOT NULL PRIMARY KEY,
    mes INT,
    ano INT
);

-- b) Dimensão Ponto de Venda
CREATE TABLE IF NOT EXISTS DIM_PDV (
    id INT NOT NULL PRIMARY KEY,
    nome VARCHAR(255),
    perfil VARCHAR(100)
);

-- c) Dimensão Linha de Produto
CREATE TABLE IF NOT EXISTS DIM_LINHA_PRODUTO (
    id INT NOT NULL PRIMARY KEY,
    nome VARCHAR(255),
    perfil VARCHAR(100)
);

-- --
-- QUESTAO 9: FATOS DISPONIBILIDADE
-- --

-- a) Fato Disponibilidade
CREATE TABLE IF NOT EXISTS FT_DISPONIBILIDADE (
    id_dim_calendario DATE,
    id_dim_pdv INT,
    id_dim_linha_produto INT,
    qtd_presenca INT,
    PRIMARY KEY (id_dim_calendario, id_dim_pdv, id_dim_linha_produto),
    FOREIGN KEY (id_dim_calendario) REFERENCES DIM_CALENDARIO(data),
    FOREIGN KEY (id_dim_pdv) REFERENCES DIM_PDV(id),
    FOREIGN KEY (id_dim_linha_produto) REFERENCES DIM_LINHA_PRODUTO(id)
);

-- b) Fato Disponibilidade Agregada
CREATE TABLE IF NOT EXISTS FT_DISPONIBILIDADE_AGREGADA (
    id_dim_calendario DATE,
    id_dim_pdv INT,
    qtd_presenca_agregada INT,
    PRIMARY KEY (id_dim_calendario, id_dim_pdv),
    FOREIGN KEY (id_dim_calendario) REFERENCES DIM_CALENDARIO(data),
    FOREIGN KEY (id_dim_pdv) REFERENCES DIM_PDV(id)
);

-- --
-- QUESTAO 10: FATOS PONTO EXTRA
-- --

-- a) Fato Ponto Extra
CREATE TABLE IF NOT EXISTS FT_PONTO_EXTRA (
    id_dim_calendario DATE,
    id_dim_pdv INT,
    id_dim_linha_produto INT,
    soma_ponto_extras INT,
    PRIMARY KEY (id_dim_calendario, id_dim_pdv, id_dim_linha_produto),
    FOREIGN KEY (id_dim_calendario) REFERENCES DIM_CALENDARIO(data),
    FOREIGN KEY (id_dim_pdv) REFERENCES DIM_PDV(id),
    FOREIGN KEY (id_dim_linha_produto) REFERENCES DIM_LINHA_PRODUTO(id)
);

-- b) Fato Ponto Extra Agregada
CREATE TABLE IF NOT EXISTS FT_PONTO_EXTRA_AGREGADA (
    id_dim_calendario DATE,
    id_dim_pdv INT,
    soma_ponto_extras_agregada INT,
    PRIMARY KEY (id_dim_calendario, id_dim_pdv),
    FOREIGN KEY (id_dim_calendario) REFERENCES DIM_CALENDARIO(data),
    FOREIGN KEY (id_dim_pdv) REFERENCES DIM_PDV(id)
);