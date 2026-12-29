# Read the Titanic data.
titanic <- read.csv("titanic.csv")

# Keep only passengers in third class.
third_class <- titanic[titanic$Pclass == 3, ]

# Save the filtered data without row numbers.
write.csv(third_class, "third_class.csv", row.names = FALSE)
