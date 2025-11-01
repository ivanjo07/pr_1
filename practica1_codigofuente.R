
#1. Abrimos los datos y los ponemos en una tabla.

read.table(file = "datos", header = T) -> datos_pr1

#2. Exploración de los datos.


#4. Se nos pide describir gráficamente la variable Tiempo,
#distinguiendo los distintos grupos de Fuente de datos y Número de modelos,
#y analizar su dependecia uno frente a otro.

#Para graficar Tiempo segun Fuente de Datos usamos un diagrama de cajas (BoxPlot),
#al tratarse de una variable cuantitativa y otra cualitativa.

boxplot(Tiempo ~ Fuente.de.datos, data = datos_pr1)

#Para describir Tiempo segun Numero de modelos usaremos otro diagrama de cajas.
#para comparar la distribución del tiempo entre el número de modelos utilizados.

boxplot(Tiempo ~ Número.de.modelos, data = datos_pr1)

#Para la cuestión de las dependecias usamos:

#Tiempo | Fuente.de.datos: Analizamos su diagrama de cajas.

#Tiempo | Número.de.modelos: usamos el comando 'cor' (correlación).

cor(x = datos_pr1$Tiempo, y = datos_pr1$Número.de.modelos)

#5. Se nos pide ahora describir gráficamente la variable Precisión,
#respecto a Fuente de datos y Número de modelos,
#y analizar su dependecia uno frente a otro.

#Para graficar Precisión segun Fuente de Datos usamos un diagrama de cajas (BoxPlot),

boxplot(Precisión ~ Fuente.de.datos, data = datos_pr1)

#Para describir Precisión segun Numero de modelos usaremos un diagrama de dispersion.
#con su respectiva recta de regresión.

plot(x = datos_pr1Precisión, y = Número.de.modelos)

# generamos el modelo lineal (regresión lineal) y la guardamos en una variable
lm(Precisión ~ Número.de.modelos, data = datos_pr1) -> regmod

regmod 

abline(regmod, col="blue")

#Para la cuestión de las dependecias usamos:

#Tiempo | Fuente.de.datos: Analizamos su diagrama de cajas.

#Tiempo | Número.de.modelos: usamos el comando 'cor' (correlación).

cor(x = datos_pr1$Tiempo, y = datos_pr1$Número.de.modelos)
