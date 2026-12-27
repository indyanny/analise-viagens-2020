# Análise de Viagens a Serviço (2020) ✈️📊

Este projeto apresenta uma análise exploratória dos gastos públicos com viagens a serviço realizadas pelo Governo Federal brasileiro ao longo do ano de 2020, desenvolvida em *R* e documentada com *R Markdown*.

## 🎯 Objetivos da Análise
O relatório responde a três perguntas principais sobre as despesas com passagens e deslocamentos:
1. *Órgãos com maiores gastos:* Quais são os 15 órgãos superiores que concentraram os maiores valores com passagens aéreas?
2. *Principais destinos:* Quais cidades/destinos representaram os maiores volumes financeiros?
3. *Sazonalidade mensal:* Como o volume de processos de viagem evoluiu mês a mês ao longo de 2020 (evidenciando o impacto da pandemia a partir de março/abril)?

## 🛠️ Tecnologias e Pacotes Utilizados
* *Linguagem:* R
* *Manipulação e Limpeza de Dados:* dplyr
* *Visualização de Dados:* ggplot2
* *Relatório Automatizado:* rmarkdown e tinytex (geração de PDF)

## 📁 Estrutura do Repositório
* viagens2020.R: Script original contendo a exploração inicial, tratamento de datas e testes dos gráficos.
* Relatório R.Rmd: Código-fonte em R Markdown estruturado para gerar o documento final.
* Relatório-R.pdf: Relatório final renderizado, pronto para leitura e visualização dos gráficos.

## 🗄️ Fonte dos Dados
Os dados utilizados neste projeto são públicos e foram extraídos do *[Portal da Transparência do Governo Federal](https://portaldatransparencia.gov.br)* (conjunto referente ao ano de 2020 — arquivo 2020_Viagem.csv). 

> Nota: O arquivo .csv original não está hospedado diretamente neste repositório devido ao seu tamanho, mas pode ser baixado gratuitamente no link oficial acima para reprodução do código.

## 🚀 Como visualizar o relatório
Para conferir os gráficos e conclusões sem precisar executar o código, basta clicar diretamente no arquivo *Relatório-R.pdf* aqui no repositório.
