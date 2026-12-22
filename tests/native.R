library(ftnonpar)

# Reference values from 0.1-88 compiled as C17.
x <- c(2, 3, 1, 4, 9, 8, 10, 7)
stopifnot(
  isTRUE(all.equal(genstring(x, 1)$y, c(rep(2.99991, 3), 4, rep(8, 4)))),
  identical(kkuip(x, 2)$metric, c(9, 12)),
  isTRUE(all.equal(pmden(1:100)$y, rep(1 / 99, 99)))
)
