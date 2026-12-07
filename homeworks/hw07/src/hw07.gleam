//// Homework 7: Gleam.

import gleam/int
import gleam/list

/// `base` raised to the power `exp`, where `exp` is a nonnegative integer.
pub fn pow(base: Int, exp: Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  case exp {
    0 -> 1
    1 -> base
    _ ->
      case exp % 2 {
        0 -> pow(base * base, exp / 2)
        _ -> base * pow(base * base, exp / 2)
      }
  }
}

fn find_factor(n: Int, i: Int) -> Int {
  case n % i {
    0 -> i
    _ -> find_factor(n, i + 1)
  }
}

/// The smallest factor of `n` greater than 1, where `n` is greater than 1.
pub fn smallest_factor(n: Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  find_factor(n, 2)
}

fn find_min(i: Int, end: Int, cur_min: Int, key: fn(Int) -> Int) -> Int {
  case i >= end {
    True -> cur_min
    _ ->
      case key(i) < key(cur_min) {
        True -> find_min(i + 1, end, i, key)
        _ -> find_min(i + 1, end, cur_min, key)
      }
  }
}

/// The integer `k` from `start` up to (but not including) `end` for
/// which `key(k)` is smallest. If several integers tie for the smallest key
/// value, return the smallest of them. Assume `start` is less than `end`.
pub fn min(start: Int, end: Int, key: fn(Int) -> Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  find_min(start, end, start, key)
}

/// The positive integer whose square is closest to `n`, where `n` is positive.
pub fn sqrt(n: Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  min(1, n + 1, fn(i) -> Int { int.absolute_value(i * i - n) })
}

/// Whether `s` is made up of adjacent pairs of equal elements.
/// An empty list is, but a list with an odd length is not.
pub fn pairs(s: List(a)) -> Bool {
  // YOUR CODE HERE (replace the code below)
  case s {
    [] -> True
    [x, y, ..rest] -> x == y && pairs(rest)
    _ -> False
  }
}

fn longer_list(a: List(Int), b: List(Int)) -> List(Int) {
  case list.length(a) > list.length(b) {
    True -> a
    False -> b
  }
}

fn longest_increasing_with_x(x: Int, rest: List(Int)) {
  case rest {
    [] -> [x]
    [y, ..restrest] ->
      case x < y {
        True ->
          longer_list(
            [x, ..longest_increasing_with_x(y, restrest)],
            longest_increasing_with_x(x, restrest),
          )
        False -> longest_increasing_with_x(x, restrest)
      }
  }
}

/// The longest sublist of `s` whose elements are strictly increasing.
/// Assume that this longest sublist is unique.
pub fn longest_increasing(s: List(Int)) -> List(Int) {
  // YOUR CODE HERE (replace the code below)
  case s {
    [] -> []
    [x, ..rest] ->
      longer_list(longest_increasing(rest), longest_increasing_with_x(x, rest))
  }
}

pub fn main() {
  echo "Try calling your functions here, then run this code with gleam run"
}
