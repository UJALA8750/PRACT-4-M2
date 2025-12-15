# Load dataset
df <- read.csv("C:/Users/IT-30/Downloads/DATASETS/College_Marks_Dataset.csv",
               stringsAsFactors = FALSE)

# Check column names
colnames(df)

# Convert College_Marks to numeric (if not already)
df$College_Marks <- as.numeric(df$College_Marks)

# Remove NA values
df_clean <- df[!is.na(df$College_Marks), ]

# Check number of valid observations
cat("Number of valid College_Marks values:", length(df_clean$College_Marks), "\n")

# One-sample t-test: test if mean College_Marks differs from 70
if(length(df_clean$College_Marks) > 1){
  t_test_result <- t.test(df_clean$College_Marks, mu = 70)
  print("One-Sample t-Test for College_Marks vs mu=70")
  print(t_test_result)
} else {
  print("Not enough valid data for t-test")
}
