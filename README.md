# Glass Identification Using Linear Discriminant Analysis (LDA)

## Project Overview

This project applies **Linear Discriminant Analysis (LDA)** to classify glass types based on their chemical composition using the Glass Identification Dataset.

The analysis focuses on identifying discriminant functions that can distinguish different glass categories through nine chemical and refractive-index predictors.

## Research Objectives

- Perform exploratory data analysis to understand the characteristics of the dataset.
- Examine multivariate normality using Mardia's test.
- Assess covariance matrix homogeneity using Box's M test.
- Analyze relationships among predictors using Pearson correlation.
- Develop an LDA classification model to predict glass types.
- Evaluate classification performance using training-testing validation and Leave-One-Out Cross-Validation (LOOCV).

## Dataset Description

The analysis uses the Glass Identification Dataset, consisting of 214 observations and 9 predictor variables.

| Variable | Description |
|---|---|
| RI | Refractive Index |
| Na | Sodium |
| Mg | Magnesium |
| Al | Aluminum |
| Si | Silicon |
| K | Potassium |
| Ca | Calcium |
| Ba | Barium |
| Fe | Iron |
| Type | Glass Classification |

The original ID variable is excluded from the analysis.

## Methodology

The project follows these analytical stages:

1. Data Import and Preprocessing
2. Descriptive Statistical Analysis
3. Exploratory Data Analysis and Visualization
4. Multivariate Normality Testing (Mardia's Test)
5. Homogeneity of Covariance Matrices (Box's M Test)
6. Pearson Correlation Analysis
7. Stratified Training and Testing Data Split (70:30)
8. Linear Discriminant Analysis (LDA)
9. Classification and Confusion Matrix Evaluation
10. Leave-One-Out Cross-Validation (LOOCV)

## Model Evaluation

The classification model is evaluated using:

- Accuracy
- Error Rate
- Sensitivity
- Precision
- Balanced Accuracy
- LOOCV Accuracy
- LOOCV Balanced Accuracy

The analysis uses a random seed of 123 to ensure reproducibility of the training-testing split.

## Tools and Technologies

- **Programming Language:** R
- **IDE:** RStudio
- **Statistical Modeling:** Linear Discriminant Analysis
- **Data Visualization:** ggplot2, corrplot

### R Packages

```r
library(MASS)
library(ggplot2)
library(MVN)
library(biotools)
library(corrplot)
```

## Repository Structure

```text
glass-identification-lda/
│
├── R/
│   └── glass_identification_lda.R
│
├── README.md
├── LICENSE
└── .gitignore
```

## How to Run

1. Install R and RStudio.
2. Install the required packages:

```r
install.packages(c("MASS", "ggplot2", "MVN", "biotools", "corrplot"))
```

3. Download the Glass Identification Dataset in CSV format.
4. Open `R/glass_identification_lda.R` in RStudio.
5. Run the script.
6. Select the dataset file when prompted by `file.choose()`.

**Note:** The CSV file must contain 11 columns without a header row, following the variable order specified in the analysis script.

## Author

**Raffi Saputra**

Statistics Study Program  
Faculty of Mathematics and Natural Sciences  
Universitas Negeri Jakarta

Academic Project — 2026

## Copyright

Copyright (c) 2026 Raffi Saputra.

This project is distributed under the MIT License. See the `LICENSE` file for details.

The license applies to the original code and documentation in this repository. Third-party datasets remain subject to their respective terms and conditions.
