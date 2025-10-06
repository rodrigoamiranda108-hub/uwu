# ANÁLISIS DE REGRESIÓN LINEAL SIMPLE

# EJERCICIO 1

# Abrir base de datos de la clase de correlación bivariada (Import Dataset - From SPSS) y
# renombrarla con las siglas ARS (análisis de regresión simple).
ARS <- read_sav("Base de datos análisis de correlación.sav")

# Diagrama de dispersión para identificar la posible asociación entre variables.
library(ggplot2)
ggplot(ARS) +
  aes(x = Depresión, y = Bienestar_social) +
  geom_point(colour = "#228b22") +
  theme_minimal()

# Prueba de normalidad de distribuciones de variables para elegir coeficiente.


# Análisis de correlación de Pearson.


# Para guardar los resultados del análisis de regresión, se crea un objeto con un nombre
# para que se guarde en la pestaña Environment.

# X = Depresión, Y = Bienestar social.
# Nombre del modelo <- lm(Y ~ X, data = nombre de base de datos)

Modelo1 <- lm(Bienestar_social ~ Depresión, data = ARS)

# Con el comando summary se obtiene el resumen del modelo: coeficientes no estandarizados
# de regresión, errores estándar, valor t y p. También se incluye el error estándar del modelo,
# el R2, el R2 ajustado, y los indicadores de ANOVA: estadístico F, grados de libertad y valor p.
summary(Modelo1)