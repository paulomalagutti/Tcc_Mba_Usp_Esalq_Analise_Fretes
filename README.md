Análise de Custos de Frete com R
Este projeto realiza uma análise detalhada dos custos de frete a partir de uma base de dados em Excel. O objetivo principal é limpar e preparar os dados, realizar o tratamento de valores discrepantes (outliers) e aplicar uma análise de Pareto (Curva ABC) para identificar as rotas que representam o maior impacto financeiro.

Adicionalmente, o projeto inclui a criação e avaliação de modelos de regressão para prever o valor do frete, comparando um modelo completo com um modelo otimizado via stepwise.

📂 Estrutura do Projeto
AnaliseFrete.R: Script principal em R que contém todo o código para a análise.

dados.xlsx: Arquivo de dados brutos com as informações de frete (não incluído no repositório por questões de privacidade).

README.md: Este arquivo, com a documentação do projeto.

📦 Bibliotecas Utilizadas
Para executar este script, as seguintes bibliotecas do R são necessárias:

readxl: Para carregar os dados da planilha Excel.

dplyr: Para manipulação e transformação de dados (funções como rename, group_by, mutate, summarize, etc.).

tidyr: Utilizada para funções de organização de dados.

ggplot2: Para a criação de visualizações gráficas (inferido para os gráficos).

jtools: Para a visualização e comparação de sumários de modelos de regressão (plot_summs).

Você pode instalar todas de uma vez com o comando:

R

install.packages(c("readxl", "dplyr", "tidyr", "ggplot2", "jtools"))
🛠️ Etapas da Análise no Script
O fluxo de trabalho do script AnaliseFrete.R é dividido nas seguintes etapas:

Carga e Limpeza Inicial:

Os dados são carregados do arquivo dados.xlsx.

Os nomes das colunas são padronizados para minúsculas e com _ no lugar de espaços para facilitar a manipulação.

Colunas desnecessárias são removidas, mantendo apenas as relevantes para a análise.

Tratamento de Duplicatas e Agrupamento:

Viagens duplicadas dentro da mesma rota são removidas, mantendo-se apenas um registro único por viagem.

O frete total por rota é calculado.

Análise e Tratamento de Outliers:

Identificação: Os outliers nos valores de frete são identificados para cada rota utilizando o método do Intervalo Interquartil (IQR). Valores que estão 1.5xIQR acima do terceiro quartil (Q3) ou 1.5xIQR abaixo do primeiro quartil (Q1) são considerados outliers.

Tratamento: Uma nova coluna, frete_analise, é criada. Os valores de frete identificados como outliers são substituídos por um valor ajustado, baseado na média ou no terceiro quartil da rota, para evitar distorções na análise.

Análise de Pareto (Curva ABC):

O objetivo é classificar as rotas com base em sua importância para o faturamento total de frete.

Cálculo: O faturamento total por rota é calculado.

Ordenação: As rotas são ordenadas em ordem decrescente de faturamento.

Porcentagem Acumulada: A porcentagem acumulada do faturamento total é calculada.

Classificação: As rotas são classificadas como:

Classe A: Rotas que somam até 80% do faturamento total.

Classe B: Rotas que somam entre 80% e 95% do faturamento total.

Classe C: As demais rotas, que representam os 5% finais do faturamento.

Modelagem Preditiva (Não presente no script de análise, mas parte do projeto original):

Criação dos Modelos: Dois modelos de regressão linear são criados para prever o fretetotal.

modelo: Um modelo com todas as variáveis preditoras consideradas relevantes.

stepmodelo: Um modelo otimizado a partir do primeiro, usando o método stepwise (seleção automática de variáveis) para encontrar um modelo mais parcimonioso.

Avaliação e Comparação: Os modelos são comparados para determinar qual tem o melhor desempenho.

📊 Métricas e Testes Realizados
Estatísticas Descritivas:

Quartis (Q1, Q3) e Intervalo Interquartil (IQR): Usados para a detecção de outliers.

Média e Mediana: Utilizadas para analisar a tendência central dos dados de frete por rota e para o tratamento dos outliers.

Análise de Pareto (Curva ABC):

Porcentagem Acumulada: Métrica principal para classificar as rotas em A, B ou C.

Avaliação de Modelos de Regressão:

R² e R² Ajustado: Para medir a proporção da variância na variável dependente que é previsível a partir das variáveis independentes.

AIC (Akaike Information Criterion) e BIC (Bayesian Information Criterion): Para comparar modelos, penalizando a complexidade. Valores menores indicam um melhor ajuste.

Erro Quadrático Médio (RMSE): Para medir a magnitude dos erros de previsão.

📈 Gráficos Gerados no Projeto Original
Boxplot de Frete por Rota:

Objetivo: Visualizar a distribuição dos valores de frete e identificar outliers graficamente antes e depois do tratamento.

Gráfico de Pareto (Curva ABC):

Objetivo: Mostrar a classificação ABC das rotas. Tipicamente, um gráfico de barras com o faturamento por rota (em ordem decrescente) e uma linha sobreposta mostrando a porcentagem acumulada do faturamento.

Comparação de Coeficientes dos Modelos (plot_summs):

Objetivo: Visualizar e comparar os coeficientes das variáveis e seus intervalos de confiança para os dois modelos (modelo e stepmodelo). As cores verde e vermelha são usadas para diferenciar os modelos.

Gráfico de Dispersão: Previsto vs. Real:

Objetivo: Avaliar a acurácia das previsões do modelo final. O eixo X mostra os valores reais de fretetotal e o eixo Y mostra os valores previstos pelo modelo. Idealmente, os pontos devem se alinhar próximo a uma reta de 45 graus.

🚀 Como Executar o Código
Clone este repositório para a sua máquina local.

Abra o RStudio e defina o diretório de trabalho para a pasta do projeto.

Certifique-se de que o arquivo de dados dados.xlsx está na mesma pasta.

Instale as bibliotecas necessárias listadas na seção "Bibliotecas Utilizadas".

Execute o script AnaliseFrete.R do início ao fim. Os resultados, como tabelas e data frames processados, serão gerados no ambiente do R.
