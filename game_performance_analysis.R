# Statistical Analysis and Game Performance Estimation Using R
# Dataset: simulated educational data; not real player telemetry.
# Requirements: base R only (no external packages).

data_file <- file.path("data", "game_performance.csv")
output_dir <- "output"

if (!file.exists(data_file)) {
  stop("Dataset not found. Run this script from the project root folder.")
}
if (!dir.exists(output_dir)) {
  dir.create(output_dir, recursive = TRUE)
}

game_data <- read.csv(data_file, stringsAsFactors = FALSE)

required_columns <- c("Game_Name", "Play_Hours", "Player_Score")
if (!all(required_columns %in% names(game_data))) {
  stop("CSV must contain: Game_Name, Play_Hours, Player_Score")
}
if (nrow(game_data) < 3) {
  stop("At least 3 observations are required for correlation and regression.")
}
if (anyNA(game_data[required_columns])) {
  stop("Missing values found in required columns.")
}
if (!is.numeric(game_data$Play_Hours) || !is.numeric(game_data$Player_Score)) {
  stop("Play_Hours and Player_Score must be numeric.")
}

# 1. Histogram: distribution of player scores
png(file.path(output_dir, "score_histogram.png"), width = 1000, height = 700)
hist(
  game_data$Player_Score,
  main = "Distribution of Player Scores",
  xlab = "Player Score",
  ylab = "Number of Games",
  col = "lightblue",
  border = "white"
)
dev.off()

# 2. Scatter plot: relationship between play hours and player score
png(file.path(output_dir, "hours_vs_score_scatter.png"), width = 1000, height = 700)
plot(
  game_data$Play_Hours, game_data$Player_Score,
  main = "Play Hours vs Player Score",
  xlab = "Play Hours",
  ylab = "Player Score",
  pch = 19,
  col = "steelblue"
)
dev.off()

# 3. Pearson correlation
correlation <- cor(
  game_data$Play_Hours,
  game_data$Player_Score,
  method = "pearson"
)

# 4. Simple linear regression
model <- lm(Player_Score ~ Play_Hours, data = game_data)

# 5. Scatter plot with fitted regression line
png(file.path(output_dir, "regression_line.png"), width = 1000, height = 700)
plot(
  game_data$Play_Hours, game_data$Player_Score,
  main = "Linear Regression: Play Hours vs Player Score",
  xlab = "Play Hours",
  ylab = "Player Score",
  pch = 19,
  col = "steelblue"
)
abline(model, col = "red", lwd = 2)
dev.off()

# 6. Estimate scores for the requested play-hour values
requested_hours <- data.frame(Play_Hours = c(5, 10, 15, 20, 25))
predictions <- predict(model, newdata = requested_hours)
prediction_table <- data.frame(
  Play_Hours = requested_hours$Play_Hours,
  Estimated_Player_Score = round(as.numeric(predictions), 2)
)

# Save reproducible outputs
write.csv(prediction_table, file.path(output_dir, "score_predictions.csv"), row.names = FALSE)

capture.output({
  cat("STATISTICAL ANALYSIS AND GAME PERFORMANCE ESTIMATION\n")
  cat("Dataset: simulated educational sample (20 observations)\n\n")
  cat("Pearson correlation:", round(correlation, 4), "\n\n")
  cat("Linear regression model:\n")
  print(summary(model))
  cat("\nPredicted scores:\n")
  print(prediction_table)
}, file = file.path(output_dir, "analysis_results.txt"))

cat("Analysis completed successfully.\n")
cat("Pearson correlation:", round(correlation, 4), "\n")
cat("Regression equation: Player_Score =",
    round(coef(model)[1], 2), "+",
    round(coef(model)[2], 2), "* Play_Hours\n")
cat("Files saved in the output/ folder.\n")
