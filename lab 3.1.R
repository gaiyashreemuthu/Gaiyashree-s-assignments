# Lab 3 Solution 1
df_data <- data.frame(
  name = c("Alice", "Bob", "Hauwa", "Hassan", "Suleiman"),
  age = c(30,25,30,27,28),
  location = c("USA", "UK","Nigeria","Niger", "Togo"))

# write to specified directory
filename <- "C:/Users/gaiya/data.csv"
write.csv(df_data, filename) 

# import the data.csv file into R
data <- read.csv(filename) 
print(head(data)) 

install.packages("readxl")
library(readxl)

file_path <- "C:/Users/gaiya/Score.xlsx"
data <- read_excel(file_path)
print(data)

install.packages("dplyr")

library(dplyr)
# Filter rows where age is greater than 20
df_filtered <- filter(df_data, age > 20)

data_filtered <- filter(data, Age > 20)

# Select the score columns
data_selected <- select(data, Score)
print(data_selected)

# Calculate the mean score
data_selected_summary <- summarize(data_selected, mean_Score = mean(Score))
print(data_selected_summary)

# Filter and summarize data using piping
result <- data_selected %>%
  filter(Score > data_selected_summary) %>%
  summarize(mean_Score = mean(Score))
print(result)
