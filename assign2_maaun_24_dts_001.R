# This is a comment
x <-5 #assign to x

x<- 10 # numeric (treated as double by default)
y<- 10.5 # numeric (double/decimal)

a<- 5L # integer
is.integer(a) #true

name <-"John"
greeting <-"Hello, R!"

flag1 <- TRUE
flag2 <- FALSE

z <- 2+3i

r <- charToRaw("R_programming")

class(x) #returns the class
typeof(x) #internal storage type

# Numeric Vector
num_vec <- c(1,2,3,4,5)

# character vector
char_vec <- c("A","B","C")

# Logical Vector
log_vec <-c(TRUE,FALSE,TRUE)

num_vec[2]

num_vec *2 

mat <- matrix (1:9, nrow=3, ncol=3)

mat[2,3] # (row 2, column 3)

mat* 2 

my_list <- list(num_vec, mat, char_vec)

df <- data.frame(
  name = c("John", "Jane", "Tom"),
  age = c(23, 35, 28),
  salary = c(50000, 60000, 58000)
)

extract_names <- df$name
print(extract_names)

extract_age <- df[["name"]]
print(extract_age)

df$gender <-c("M", "F", "M")
print(df)

row_1 <-df[1]
print(row_1)

df <- rbind(df, data.frame(
  name="alice",
  age=30,
  salary = 55000,
  gender = "F"
))

install.packages("dplyr")

library(dplyr)
#filter rows where age is greater than 30
df_filtered <-filter(df,age>30)

#select the name and age columns
df_selected <- select(df, name, age)

#Calculate the mean salary
df_summary <- summarize(df, mean_salary = mean(salary))

#Filter and summarize data using piping
result <-df %>%
  filter(age>30) %>%
  summarize(mean_salary=mean(salary))




  

