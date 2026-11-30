#load packages
library(ggplot2)
library(dplyr)
library(tidyr)
library(kableExtra)
library(knitr)

# Prompt:
# The year is 2021. Now that millions of people have been vaccinated and 
# subsequently infected by COVID, the FDA is re-investigating the efficacy of the
# vaccine. As an analyst at the FDA, you are tasked with answering the question -
# does the COVID vaccine reduce the mortality rate of COVID infection?
# (We are keeping the analysis limited to this data set.)

#load the data
data <- read.csv("./covid_dataset.csv")

#EDA
head(data)
summary(data)

# Calculate the mortality rates by vaccine_status
table(data$vaccine_status, data$outcome)

mortality_rates_vaccine <- data %>%
  group_by(vaccine_status) %>%
  summarize(
    Total = n(),
    Deaths = sum(outcome == "death"),
    `Mortality Rate` = Deaths / Total
  ) %>%
  kable(
    col.names = c("Vaccine Status", "Sample Size", "Deaths", "Mortality Rate")
  ) %>%
  kable_classic()

mortality_rates_vaccine

#mortality rate by age_group
mortality_rate_age <- data %>%
  select(age_group, outcome) %>%
  group_by(age_group) %>%
  summarize(
    Total = n(),
    Deaths = sum(outcome == "death"),
    mortality_Rate = Deaths / Total
  ) %>%
  kable(
    col.names = c("Age Group", "Sample Size", "Deaths", "Mortality Rate")
  ) %>%
  kable_classic()

mortality_rate_age

#Applications by vaccine_status, age_group
applications_vaccine_status_age <- data %>%
  select(age_group, vaccine_status) %>%
  group_by(age_group, vaccine_status) %>%
  summarize(
    Total = n()
  )
ggplot(applications_vaccine_status_age, aes(x = age_group, y = Total, fill = vaccine_status)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Study Population by Age and Vaccine Status", 
       x = "Age Group", 
       y = "Frequency",
       fill = "Vaccine Status") +
  theme_minimal()

#See mortality rates broken down by vaccine_status and age_group
mortality_rates_vaccine_status_age <- data %>%
  group_by(age_group, vaccine_status) %>%
  summarize(
    Total = n(),
    Deaths = sum(outcome == "death"),
    mortality_Rate = Deaths / Total
  )

head(mortality_rates_vaccine_status_age)

ggplot(mortality_rates_vaccine_status_age, aes(x = age_group, y = mortality_Rate, fill = vaccine_status)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Mortality Rates by Age and Vaccine Status", 
       x = "Age Group", 
       y = "Mortality Rate",
       fill = "Vaccine Status"
       ) +
  theme_minimal()
