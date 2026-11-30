#Script to run all files in one go

# Create a results folder
dir.create("../results", showWarnings = FALSE)

# List the files in the correct order
files <- c(
  "R/01_load.qmd",
  "R/02_clean.qmd",
  "R/03_augment.qmd",
  "R/04_describe.qmd",
  "R/05_analysis.qmd"
)

# Run each file
for (file in files) {
  
  message("Running ", file)
  
  status <- system2("quarto", c("render", file))
  
  if (status != 0) {
    stop(paste("Something went wrong in", file))
  }
  
  html_file <- sub("\\.qmd$", ".html", file)
  file.rename(html_file, file.path("../results", html_file))
}