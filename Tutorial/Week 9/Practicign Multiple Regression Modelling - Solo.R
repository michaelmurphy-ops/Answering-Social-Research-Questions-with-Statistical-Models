library(readr)
Share_Price_Data <- read_csv("Share Price Data.csv")

# the last 3 variables are category variables so we need to convert them into dummy variables
# the lines below turn them into factors in order to do so

Share_Price_Data$Competition <- as.factor(Share_Price_Data$Competition)
Share_Price_Data$Sector <- as.factor(Share_Price_Data$Sector)
Share_Price_Data$Type <- as.factor(Share_Price_Data$Type)

contrasts(Share_Price_Data$Competition)
contrasts(Share_Price_Data$Sector)
contrasts(Share_Price_Data$Type)

# results show the base categories, comeptition = 0, sector = 1, type = 0

suppressPackageStartupMessages(library(GGally))
ggpairs(Share_Price_Data)

#ggpairs(), draws a grid comparing every variable with every other variable

model_1 <- lm(Share_Price ~)