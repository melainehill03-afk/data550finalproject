# Project Description

This project analyzes information from the Rover Environmental Monitoring Station (REMS) on Mars. The goal is to gain a better understanding of climate and weather across the year on Mars.

## Generating the Final Report
* Use the Makefile to generate the report (Final_Project.html)

## Code Organization
* `code/data_cleaning.R` - re-formats mars_date_time variable and ensures all variables are read as numeric
* `code/tableone.R` - builds table 1 and stores in output folder as rds file
* `code/figure.R` - builds figure of temperatures and UV radiation and stores in output folder as rds file
* `code/render_report.R` - generates Final_Project.html

## R Packages

This project utilizes renv to track and manage R package dependencies. To synchronize your project repository, use the following steps:

1. In the R console: run 'source("renv/activate.R")'
2. Run 'renv::restore()' to install all packages recorded in the lockfile

OR use this shortcut using the Makefile:

1. Run 'make install' in the terminal
2. Verify that this worked properly by running 'renv::status()' in the console

# Using Docker to Generate the Report

Docker provides a streamlined method to generate the final report, including all required package installations.

## Building the Image

1. Ensure that Docker is running and you are in the root directory of the project.
2. Execute: docker build -t YOUR_DOCKERHUB_USERNAME/project_image:latest .

## Link to Image on DockerHub

The image is available on DockerHub and can be accessed using: docker pull madelynhill/final_image:latest

https://hub.docker.com/repository/docker/madelynhill/final_image/general

## Generating the Automated Report

1. Run 'make report'
2. The completed report will be stored in final_report/Final_Project.html