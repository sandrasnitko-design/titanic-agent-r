# Load the dplyr package for grouping and summarising data.
library(dplyr)

# Read the third-class passenger data.
third_class <- read.csv("third_class.csv")

# Calculate the mean survival value for each sex.
survival_by_sex <- third_class |>
  group_by(Sex) |>
  summarise(mean_survival = mean(Survived))

# Save the summary without row numbers.
write.csv(survival_by_sex, "survival.csv", row.names = FALSE)
