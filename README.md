# Projeto ETL - Teste de Engenharia de Dados

Este repositório contém um projeto ETL completo desenvolvido com a ferramenta Pentaho Data Integration (PDI), como solução para um teste de engenharia de dados. O projeto lê um único dataset (`.csv`) e o utiliza para popular um Data Warehouse (DW) com modelo dimensional (Star Schema).

## 1. Descrição do Projeto

O objetivo deste ETL é processar dados de coletas em pontos de venda (PDV) e carregá-los em um modelo dimensional. O processo é orquestrado por um job principal que executa três transformações em sequência:

1.  **Carga de Dimensões (Q8):** Popula as tabelas `DIM_CALENDARIO`, `DIM_PDV` e `DIM_LINHA_PRODUTO` com dados únicos extraídos do CSV.
2.  **Carga Fato Disponibilidade (Q9):** Processa as métricas de "Disponibilidade", filtrando pelo mês de Setembro/2020, e carrega as tabelas `FT_DISPONIBILIDADE` (granular) e `FT_DISPONIBILIDADE_AGREGADA` (agregada por PDV).
3.  **Carga Fato Ponto Extra (Q10):** Processa as métricas de "Ponto Extra", filtrando pelo mês de Setembro/2020, e carrega as tabelas `FT_PONTO_EXTRA` (granular) e `FT_PONTO_EXTRA_AGREGADA` (agregada por PDV).

## 2. Ferramentas Utilizadas

* **ETL:** Pentaho Data Integration (PDI) 9.x (Kitchen / Spoon)
* **Banco de Dados (Destino):** MySQL (o DDL está otimizado para MySQL)
* **Dataset (Origem):** `DATASET_TESTE_DE.csv`

## 3. Estrutura do Repositório