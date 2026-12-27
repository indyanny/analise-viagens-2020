
# Carregando os dados
?read.csv

viagens <- read.csv(
file = "C:/2020_20261220_Viagens/2020_Viagem.csv",
sep = ';',
dec = ',',
fileEncoding = "Latin1"
)

# Verifica se os dados foram carregados corretamente
head(viagens)

# Permite uma melhor apresentação da tabela
View(viagens)

# Verifica o número de observações e colunas do dataset
dim(viagens)

# Para recuperar algumas informações da dataset (valor mínimo, máximo, média)
?summary
summary(viagens)
summary(viagens$Valor.passagens)

# Instalando pacotes dplyr
#install.packages("dplyr")
library(dplyr)

# Executa a função dplyr
glimpse(viagens)

# Converte o campo para o tipo data no formato desejado
?as.Date
viagens$data.inicio <- as.Date(viagens$Período...Data.de.início,
                               "%d/%m/%Y")
glimpse(viagens)

# Formata o campo data para mês e ano
viagens$data.inicio.formatada <- format(viagens$data.inicio, "%Y-%m")
viagens$data.inicio.formatada
?format

#Plota o histograma
hist(viagens$Valor.passagens)

# Valores min, max, média
summary(viagens$Valor.passagens)

# Visualiza os valores em boxplot
boxplot(viagens$Valor.passagens)

# Calcula o desvio padrão
sd(viagens$Valor.passagens)

# Verifica se existem campos com valores não preenchidos
?is.na
# Conta a quantidade de colunas não preenchidas
?colSums

colSums(is.na(viagens))

# Verifica quantidade de ocorrências para cada categoria
str(viagens$Situação)

# Verifica quantidade de ocorrências para cada classe
table(viagens$Situação)

# Para obter o valor em percentual
prop.table(table(viagens$Situação))*100

# 1.Quais órgãos estão gastando mais com passagens aéreas?
# Criando dataframe com os 15 órgãos que gastam mais 
p1 <- viagens %>%
  group_by(Nome.do.órgão.superior) %>%
  summarise(n = sum(Valor.passagens)) %>%
  arrange(desc(n)) %>%
  top_n(15)

names(p1) <- c("orgao","valor")

p1

# Instalando os pacotes ggplot
#install.packages("ggplot2")
library(ggplot2)

# Plotando os dados com ggplot
ggplot(p1,aes(x = reorder(orgao,valor), y = valor))+
  geom_bar(stat = "identity", fill = "#0ba791")+
  geom_text(aes(label = paste0("R$ ", round(valor / 1e6, 1), "M")), hjust = -0.1, size = 3)+
  coord_flip()+
  scale_y_continuous(expand = expansion(mult = c(0, 0.25)))+
  labs(x = "Órgãos", 
       y = "Valor Gasto (em Milhões de R$)", 
       title = "Top 15 Órgãos por Gasto com Passagens")+
  theme_minimal()

# Descobrindo os valores gastos por cidade
p2 <- viagens %>%
  group_by(Destinos) %>%
  summarise(n = sum(Valor.passagens)) %>%
  arrange(desc(n)) %>%
  top_n(15)

names(p2) <- c('destino','valor')

# Criando o gráfico
ggplot(p2,aes(x = reorder(destino,valor), y = valor))+
  geom_bar(stat ="identity", fill = "#0ba791")+
  geom_text(aes(label = paste0("R$ ", round(valor / 1e6, 1), "M")), hjust = -0.1, size = 3)+
  coord_flip()+
  scale_y_continuous(expand = expansion(mult = c(0, 0.25)))+
  labs(x = "Destino", 
       y = "Valor Gasto (em Milhões de R$)",
       title = "Top 15 Destinos por Valor Gasto")+
  theme_minimal()
options(scipen = 999)

# Descobrindo quantidade de viagens por mês
p3 <- viagens %>%
  group_by(data.inicio.formatada) %>%
  summarise(qtd = n_distinct(Identificador.do.processo.de.viagem))
head(p3)

# Criando o gráfico
ggplot(p3,aes(x = data.inicio.formatada, y = qtd, group = 1))+
  geom_line(color = "#0ba791", linewidth =  1)+
  geom_point(color = "#0ba791", size = 2.5)+
  labs(x = "Mês/Ano", y = "Quantidade de Viagens", title = "Evolução Mensal de Viagens")+
  theme_minimal()+
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

#Visualização dos dados
install.packages("rmarkdown")
install.packages("tinytex")
tinytex::install_tinytex()
