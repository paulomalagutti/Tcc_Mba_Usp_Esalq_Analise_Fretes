# Analise exploratorio e ajuste dos dados


# Carregar dados
dados <- readxl::read_excel("dados.xlsx")

# Renomear as colunas, ajustar para minúsculas e sem espaços
colnames(dados) <- tolower(gsub(" ", "_", colnames(dados)))

dados <- rename(dados, forma = cd_forma_pagamento, reboque = ds_tipo_reboque)

# Agrupar os dados por rota e calcular o total do frete
dados <- dados %>%
  group_by(rota) %>%
  distinct(viagem, .keep_all = TRUE) %>%
  arrange(desc(frete))
  mutate(fretetotal = sum(frete))%>%
  group_split(mês)
  
  

# Criar um novo dataframe apenas com as colunas relevantes
dados <- dados[, c("mês","viagem","rota", "região", "km", "frete","transportador", "forma")]

# Separar dados mês a mês



# Calcular os limites superior e inferior por rota usando o método IQR
outliers <- dados %>%
  group_by(rota) %>%
  mutate(q1 = quantile(frete, 0.25),
         q3 = quantile(frete, 0.75),
         iqr = q3 - q1,
         limite_superior = q3 + 1.5 * iqr,
         limite_inferior = q1 - 1.5 * iqr) %>%
  filter(frete > limite_superior | frete < limite_inferior)


+# Calcular a mediana e a média por rota nos dados outliers
outliers <- outliers %>%
  group_by(rota) %>%
  mutate(mediana_rota = median(frete),
         media_rota = mean(frete))

# Ajuste Outliers

outliers$frete_analise <- ifelse(outliers$media_rota < outliers$q3, outliers$q3, outliers$media_rota)


summary(outliers)


# Combinar as informações das bases de dados outliers e dados2
dados_outliers <- merge(dados_media, outliers, by = "rota", all.x = TRUE)


dados_ajustados <- dados_outliers %>%
  group_by(rota) %>%
  select(rota, frete_medio, frete, frete_analise)

# Substituir os valores de frete pela média de frete por rota
dados_outliers$fretetotal <- dados_outliers$fretetotal_media

# Visualizar os dados atualizados
View(dados_outliers)







# Calcular o frete total e a contagem de viagens por região, rota, transportador e forma de pagamento
custos <- dados %>%
  group_by(região, rota, transportador, forma) %>%
  summarize(frete_analise = sum(frete_analise),
            viagem = n())

# Visualizar o resultado
print(custos)


# Calcular o valor total para cada rota
fretetotal_por_rota <- dados %>%
  group_by(rota) %>%
  summarize(frete_analise = sum(frete_analise))

# Ordenar em ordem decrescente
fretetotal_por_rota <- fretetotal_por_rota %>%
  arrange(desc(frete_analise))

# Calcular a porcentagem acumulada
fretetotal_por_rota <- fretetotal_por_rota %>%
  mutate(porcentagem_acumulada = cumsum(frete_analise) / sum(frete_analise))

# Classificar em categorias A, B e C
fretetotal_por_rota <- fretetotal_por_rota %>%
  mutate(classificacao_abc = case_when(
    porcentagem_acumulada <= 0.8 ~ "A",
    porcentagem_acumulada <= 0.95 ~ "B",
    TRUE ~ "C"
  ))

