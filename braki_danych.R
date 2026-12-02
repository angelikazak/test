library(mice)
library(ggplot2)
library(ggmice)

ggmice(nhanes, aes(x= age, ))
dane_kraje %>%
  
plot_pattern(dane_wybrane)

set.seed(2026)
imp <- mice(dane_wybrane, m = 5, maxit = 10, printFlag = FALSE)
plot_trace(imp, trend = TRUE)
ggmice(imp, aes(x = WorkExp, y = ConvertedCompYearly )) + geom_point()
ggmice(imp, aes(x = ConvertedCompYearly)) + geom_density()

library(dplyr)

wybrane_kolumny <- c(
  "Age",
  "AIAcc",
  "AIComplex",
  "AISelect",
  "AISent",
  "AIThreat",
  "CompTotal",
  "DevType",
  "EdLevel",
  "Employment",
  "ICorPM",
  "JobSat",
  "LearnCodeAI",
  "NewRole",
  "OrgSize",
  "PurchaseInfluence",
  "RemoteWork",
  "SOComm",
  "SOFriction",
  "SOPartFreq",
  "SOVisitFreq",
  "ToolCountPersonal",
  "ToolCountWork",
  "WorkExp",
  "YearsCode",
  "Responseld",
  "MainBranch",
  "Industry",
  "Country",
  "Currency",
  "LanguageChoice",
  "AIModelsHaveWorkedWith",
  "AIModelsWantToWorkWith",
  "AIToolPlan to partially use AI",
  "AIToolPlan to mostly use AI",
  "AIFrustration",
  "ConvertedCompYearly"
)

dane_wybrane <- dane_kraje %>%
  select(any_of(wybrane_kolumny))

setwd("C:/Users/milen/Desktop/klon_projekt_r/analiza")

write.csv(x = dane_wybrane, file = "dane_wybrane.csv", row.names= TRUE)
