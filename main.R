library(tercen)
library(dplyr)

ctx <- tercenCtx()

# Get parameters
alpha <- ctx$op.value("alpha", type = as.double, default = 0.05)

# Helper: skewness (Fisher's g1)
calc_skewness <- function(x) {
  n <- length(x)
  m <- mean(x)
  s <- sd(x)
  if (s == 0 || n < 3) return(NA_real_)
  (n / ((n - 1) * (n - 2))) * sum(((x - m) / s)^3)
}

# Helper: excess kurtosis (Fisher's g2)
calc_kurtosis <- function(x) {
  n <- length(x)
  m <- mean(x)
  s <- sd(x)
  if (s == 0 || n < 4) return(NA_real_)
  g2 <- (n * (n + 1) / ((n - 1) * (n - 2) * (n - 3))) * sum(((x - m) / s)^4)
  g2 - (3 * (n - 1)^2) / ((n - 2) * (n - 3))
}

# Get input data grouped by cell (row x column combination)
data <- ctx$select() %>% as_tibble()

# Compute per cell
result <- data %>%
  group_by(.ci, .ri) %>%
  summarise(
    n = n(),
    W = tryCatch(shapiro.test(.y)$statistic[[1]], error = function(e) NA_real_),
    p_value = tryCatch(shapiro.test(.y)$p.value, error = function(e) NA_real_),
    skewness = calc_skewness(.y),
    kurtosis = calc_kurtosis(.y),
    .groups = "drop"
  ) %>%
  mutate(
    is_normal = ifelse(is.na(p_value), "NA",
                       ifelse(p_value > alpha, "yes", "no"))
  )

# Return result to Tercen
result %>%
  ctx$addNamespace() %>%
  ctx$save()
