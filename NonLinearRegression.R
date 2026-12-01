#Gamma GLM
gamma.model <- glm(
  score ~ gdp_per_capita + social_support +
    healthy_life_expectancy + freedom,
  data = newhappiness.clean,
  family = Gamma(link = "inverse")
)

summary(gamma.model)


#Compare models
AIC(mlr.reduce, gamma.model)
BIC(mlr.reduce, gamma.model)

#Gamma GLM Pearson residuals vs fitted values
plot(fitted(gamma.model),
     residuals(gamma.model, type = "pearson"),
     xlab = "Fitted Values",
     ylab = "Pearson Residuals")

abline(h = 0, lty = 2)
