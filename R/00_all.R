#Script to run all files in one go

# Create results folder in the project root
dir.create("results", showWarnings = FALSE)

# Get the absolute path to the results folder
results_folder <- normalizePath("results")

# List files in the correct runningorder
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
  
  status <- system2("quarto", c(
    "render", file,
    "--output-dir", shQuote(results_folder),
    "-M", "embed-resources:true"
  ))
  
  if (status != 0) {
    stop(paste("Something went wrong in", file))
  }
}

message("All files completed successfully")