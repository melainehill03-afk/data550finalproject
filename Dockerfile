# STAGE ONE
FROM rocker/tidyverse:4.5.1 as base

RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project

RUN mkdir -p renv
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN mkdir renv/.cache
ENV RENV_PATHS_CACHE=renv/.cache

RUN Rscript -e "renv::restore(prompt = FALSE)"

# STAGE TWO

FROM rocker/tidyverse:4.5.1

RUN mkdir /home/rstudio/project

WORKDIR /home/rstudio/project
COPY --from=base /home/rstudio/project .

# STAGE THREE

WORKDIR /home/rstudio/project

COPY Makefile .
COPY Final_Project.Rmd .
COPY README.md .

RUN mkdir -p code output data final_report

COPY data/REMS_Mars_Dataset.csv data/

# STAGE FOUR

COPY code/data_cleaning.R code
COPY code/tableone.R code
COPY code/figure.R code
COPY code/render_report.R code

CMD ["make"] 