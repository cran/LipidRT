#' LipidRT Shiny app
#'
#' Interactive user interface for lipid filtering and retention time (RT)
#' prediction using LipidRT.
#'
#' @details
#' To provide a more interactive and user-friendly experience, a Shiny
#' application was developed to implement the LipidRT workflow through a
#' graphical interface. The application enables users to perform all steps
#' of the analysis in a visual and intuitive manner.
#'
#' @return
#' No return value. This function launches the LipidRT Shiny application
#' in an interactive R session.
#'
#' @examples
#' \donttest{
#' if (interactive()) {
#'   LipidRTapp()
#' }
#' }
#'
#' @author Celia Regal Marques <celia_regal@iislafe.es>
LipidRTapp <- function() {
  for (pkg in c("shiny", "shinythemes", "shinyjs", "plotly", "zip")) {
    if (!requireNamespace(pkg, quietly = TRUE)) {
      stop(
        paste0("Package '", pkg, "' must be installed to use this function."),
        call. = FALSE
      )
    }
  }

  if (interactive()) {
    shiny::runApp(system.file("LipidRTapp", package = "LipidRT"))
  } else {
    stop("Only available for interactive sessions")
  }
}
