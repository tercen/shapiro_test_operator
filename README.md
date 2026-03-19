# Shapiro-Wilk Normality Test Operator

Tests whether data follows a normal distribution using the Shapiro-Wilk test. Also reports skewness and kurtosis. Operates per cell (row x column combination).

## Input Projection

| Zone | Factor | Required | Description |
|------|--------|----------|-------------|
| y-axis | Measurement | Yes | Numeric values to test for normality |
| Row | Variable | No | Stratification factor (e.g., variable name) |
| Column | Group | No | Stratification factor (e.g., species, condition) |

The Shapiro-Wilk test is run independently for each row x column cell. Each cell must contain between 3 and 5000 observations.

## Properties

| Name | Type | Default | Description |
|------|------|---------|-------------|
| alpha | Double | 0.05 | Significance level for the normality decision. If p > alpha, the cell is classified as "yes" (normal). |

## Output

| Column | Type | Description |
|--------|------|-------------|
| W | double | Shapiro-Wilk W statistic (closer to 1 = more normal) |
| p_value | double | P-value of the Shapiro-Wilk test |
| skewness | double | Sample skewness (Fisher's g1) |
| kurtosis | double | Sample excess kurtosis (Fisher's g2; 0 for a normal distribution) |
| is_normal | string | "yes" if p > alpha, "no" otherwise |
| n | int32 | Number of observations tested in the cell |

## Example

With the iris dataset:
- y-axis: measurement value (e.g., Sepal.Length)
- Row: variable name
- Column: Species

This produces one result row per variable x species combination (e.g., 4 variables x 3 species = 12 rows), each with the Shapiro-Wilk test result and descriptive statistics.

## References

- Shapiro, S. S., & Wilk, M. B. (1965). An analysis of variance test for normality. Biometrika, 52(3-4), 591-611.
