# STAT 184 Assignment 4.1: Does the COVID Vaccine Reduce Mortality?

## Introduction

This repository contains my Quarto assignment analyzing whether the COVID vaccine reduces the mortality rate of COVID infection. I took an existing R script and turned it into a Quarto document that renders to a PDF. The data has 268,166 people infected with COVID, with their age group (under 50 or 50+), vaccine status, and outcome (survived or died).

## Implementation

I set up the YAML header with a title, authors, date, table of contents, and PDF output, then split the R script into labeled code chunks. All chunks run but hide their code, except the main analysis chunk. Each plot and table has a caption, alt text, and a cross-reference label so I could refer to it in the narrative. I also used inline R code to calculate values in the text and added a code appendix at the end.

The main issues I ran into:

- **Missing package:** Rendering failed because `kableExtra` wasn't installed, so I installed it in the console instead of the document so it doesn't reinstall every time it renders.
- **Inline code error:** My inline code ran before the data was loaded, so I moved the setup chunks to the top of the document.
- **Duplicate plot titles:** After adding titles with Quarto's `fig-cap` option, each plot showed its title twice because the ggplot code still had a title in `labs()`. I removed the title from the code so it only comes from Quarto.

## Results

At first the vaccine looks worse, since vaccinated people had a higher overall mortality rate (0.41% vs 0.17%). But most of the 50+ group was vaccinated, and older people are much more likely to die from COVID. When comparing within each age group, vaccinated people had a lower mortality rate in both groups, most noticeably for 50+ (1.68% vs 5.96%).

Based on this dataset, I concluded that the COVID vaccine does appear to reduce the mortality rate of COVID infection.

## Contact

Nicholas Durai | nrd5379@psu.edu
