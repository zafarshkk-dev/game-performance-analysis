# Game Performance Analysis in R

A beginner-friendly statistical analysis project that explores the relationship between gaming hours and player scores using **R, data visualization, Pearson correlation, and simple linear regression**.

> **Dataset notice:** The 20 observations in this repository are simulated for educational purposes. They are not real player telemetry and should not be used to make claims about actual gaming performance.

## Project objectives

- Explore the distribution of player scores using a histogram.
- Visualize play hours against player scores with a scatter plot.
- Measure linear association using Pearson's correlation coefficient.
- Fit a simple linear regression model.
- Estimate scores for 5, 10, 15, 20, and 25 play hours.

## Repository structure

```text
game-performance-analysis/
├── .github/
│   └── workflows/
│       └── r-analysis.yml
├── data/
│   └── game_performance.csv
├── output/
│   ├── analysis_results.txt
│   ├── hours_vs_score_scatter.png
│   ├── regression_line.png
│   ├── score_histogram.png
│   └── score_predictions.csv
├── .gitignore
├── game_performance_analysis.R
└── README.md
```

## Dataset

The CSV contains 20 simulated observations.

| Column | Description |
|---|---|
| `Game_Name` | Game title used to identify each observation |
| `Play_Hours` | Simulated number of hours |
| `Player_Score` | Simulated player score |

## Tools and methods

- **Language:** R
- **Dependencies:** Base R only; no external packages required
- **Data input:** CSV using `read.csv()`
- **Visualization:** `hist()` and `plot()`
- **Correlation:** Pearson correlation using `cor()`
- **Regression:** Simple linear model using `lm()`
- **Prediction:** `predict()`

## Run the analysis

Install R (R 4.0 or newer recommended), clone or download this repository, and run the following command from the project root:

```bash
Rscript game_performance_analysis.R
```

You can also open the script in RStudio. Make sure the working directory is the repository's root folder before running it.

The script checks the input file and required columns, creates the `output/` directory if needed, generates the plots, writes the prediction CSV, and saves a text summary.

## Results and visualizations

The committed output folder contains example results generated from the included simulated dataset.

### Score distribution

![Histogram of player scores](output/score_histogram.png)

### Play hours and player score

![Scatter plot of play hours and player scores](output/hours_vs_score_scatter.png)

### Linear regression

![Regression line for play hours and player score](output/regression_line.png)

### Prediction output

The model estimates scores at 5, 10, 15, 20, and 25 play hours. See [score_predictions.csv](output/score_predictions.csv) and [analysis_results.txt](output/analysis_results.txt) for the saved results.

## Automated analysis

A GitHub Actions workflow is included at `.github/workflows/r-analysis.yml`. It runs the R script on pushes and pull requests targeting `main`, and uploads the generated output folder as a workflow artifact.

## Limitations

- The dataset is small and simulated.
- The model demonstrates statistical techniques; it is not a validated gaming-performance predictor.
- A correlation does not establish causation.
- Predictions are estimates based only on this sample.

## Learning outcomes

This project demonstrates basic data import, validation, exploratory visualization, correlation analysis, simple linear regression, and prediction in R.
