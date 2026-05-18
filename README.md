# NFL Fourth Down Decision-Making Analysis

## Project Overview

This project analyzes NFL fourth down decision-making trends from 2018 to 2025 using play-by-play data. The goal of this analysis was to explore how aggressive NFL teams are on fourth down, how often teams successfully convert, and how factors such as yards to go and field position impact decision-making.

The project combines Python, SQL, and Tableau to clean, analyze, and visualize NFL play-by-play data in an interactive dashboard format.

---

## Goals

- Analyze historical NFL fourth down aggressiveness trends
- Compare team aggressiveness rankings
- Evaluate fourth down conversion success rates
- Study how yards to go affects go-for-it decisions
- Examine how field position impacts aggressiveness

---

## Dataset

The dataset used in this project comes from NFL play-by-play data from 2018 through 2025.

Data was stored as parquet files and processed into smaller CSV summary tables for visualization in Tableau.

Main data sources include:
- NFL play-by-play parquet files
- Processed CSV summary tables created in Python

---

## Tools Used

- Python
- Pandas
- DuckDB
- Tableau Public
- Jupyter Notebook
- SQL

---

## Key Questions

This project explores several questions related to NFL fourth down behavior:

- Are NFL teams becoming more aggressive on fourth down over time?
- Which NFL teams are the most aggressive on fourth down?
- Which teams are the most successful at converting fourth downs?
- How does yards to go affect go-for-it decisions?
- How does field position impact aggressiveness?

---

## Analysis Process

1. Loaded and combined NFL play-by-play parquet files
2. Filtered fourth down plays from the dataset
3. Calculated fourth down aggressiveness metrics
4. Created processed summary CSV tables
5. Performed SQL analysis using DuckDB
6. Built Tableau visualizations and dashboard

---

## Dashboard Preview

![NFL Fourth Down Dashboard](images/nfl_fourth_down_dashboard.png)

---

## Key Findings

- NFL teams have become more aggressive on fourth down over time
- Fourth down aggressiveness increased significantly after 2020
- Teams are most aggressive in the red zone and opponent territory
- Teams are much less likely to attempt fourth downs with longer yards to go
- Some teams consistently show much higher aggressiveness than league averages

---

## Future Improvements

Potential future improvements for this project include:

- Adding Expected Points Added (EPA) analysis
- Building win probability models
- Creating interactive Tableau filters
- Comparing coaching tendencies
- Adding playoff and game situation analysis

---

## Author

Sean Park  
University of Michigan — Information Analysis  
Sports Analytics & Data Analytics