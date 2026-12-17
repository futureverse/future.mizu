#' @tags detritus-files
#' @tags mizu_multisession
#' @tags future.tests
#' @tags skip_on_cran

if (requireNamespace("future.tests")) {
  results <- future.tests::check("future.mizu::mizu_multisession", timeout = 30.0, exit_value = FALSE)
  stopifnot(attr(results, "exit_code") == 0L)
  gc()
}
