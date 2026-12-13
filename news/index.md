# Changelog

## Version (development version)

### Bug Fixes

- [`result()`](https://future.futureverse.org/reference/result.html) on
  a canceled `MizuFuture` whose worker still produced a `FutureResult`
  (e.g. `cancel(f, interrupt = FALSE)` or after already collecting the
  result) returned the `FutureResult` instead of signaling a
  `FutureCanceledError`.

## Version 0.1.1

### Bug Fixes

- Work around a race condition in **mizu** where canceling a task that
  was completing could cause
  [`result()`](https://future.futureverse.org/reference/result.html) /
  [`value()`](https://future.futureverse.org/reference/value.html) to
  signal a plain `FutureError` (`mizu: task handle already collected`)
  instead of a `FutureCanceledError`.

- [`result()`](https://future.futureverse.org/reference/result.html) on
  a canceled and interrupted `MizuFuture` signaled a
  `FutureInterruptError` instead of a `FutureCanceledError`.

- Calling
  [`value()`](https://future.futureverse.org/reference/value.html) or
  [`result()`](https://future.futureverse.org/reference/result.html) on
  a `MizuFuture` that had already been collected and then canceled with
  [`cancel()`](https://future.futureverse.org/reference/cancel.html)
  failed with `mizu: task handle already collected`, instead of
  returning the cached result (so
  [`value()`](https://future.futureverse.org/reference/value.html) can
  signal a `FutureCanceledError`).

## Version 0.1.0

- Released on R-universe. The future backend is fully compliant with the
  Future API.

## Version 0.0.1

- Initial version. Implements the `mizu_multisession` future backend,
  which runs futures in parallel R workers on the local machine using
  the **mizu** package.
