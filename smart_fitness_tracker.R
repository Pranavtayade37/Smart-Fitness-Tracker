PROJECT TITLE: SMART FITNESS TRACKER

OBJECTIVE:
  To develop a fitness tracking system using R that calculates BMI, estimates daily calorie needs, and provides personalized health recommendations.

FEATURES:
  
  1. User Registration
2. BMI Calculation
3. Fitness Category Detection
4. Daily Calorie Requirement Calculation
5. Health Recommendations
6. Fitness Score Generation

R PROGRAM:
  
  cat("=================================\n")
cat("     SMART FITNESS TRACKER\n")
cat("=================================\n")

name <- readline("Enter Name: ")
age <- as.numeric(readline("Enter Age: "))
gender <- readline("Enter Gender (Male/Female): ")
weight <- as.numeric(readline("Enter Weight (kg): "))
height <- as.numeric(readline("Enter Height (m): "))

bmi <- weight/(height^2)

cat("\n------ FITNESS REPORT ------\n")
cat("Name :", name, "\n")
cat("Age :", age, "\n")
cat("Gender :", gender, "\n")
cat("Weight :", weight, "kg\n")
cat("Height :", height, "m\n")
cat("BMI :", round(bmi,2), "\n")

if(bmi < 18.5){
  status <- "Underweight"
  score <- 60
}
else if(bmi < 25){
  status <- "Healthy"
  score <- 100
}
else if(bmi < 30){
  status <- "Overweight"
  score <- 75
}
else{
  status <- "Obese"
  score <- 50
}

cat("Fitness Status :", status, "\n")
cat("Fitness Score :", score, "/100\n")

calories <- weight * 24
cat("Daily Calories Required :", round(calories), "Kcal\n")

cat("\nHealth Recommendation:\n")

if(status == "Underweight"){
  cat("- Increase healthy calorie intake.\n")
}
else if(status == "Healthy"){
  cat("- Maintain your current lifestyle.\n")
}
else if(status == "Overweight"){
  cat("- Exercise regularly and reduce junk food.\n")
}
else{
  cat("- Consult a fitness trainer and follow a diet plan.\n")
}

cat("\nThank You For Using Smart Fitness Tracker\n")
