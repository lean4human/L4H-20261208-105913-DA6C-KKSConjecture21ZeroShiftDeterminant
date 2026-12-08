import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.PowerSeries.Binomial

open scoped BigOperators

/-- The determinant on the left of (10.1), with the binomial convention (1.2). -/
noncomputable def KKSConjecture21.det (n : ℕ) : ℝ :=
  (Matrix.of fun i j : Fin n =>
    (2 : ℝ) ^ i.val * Ring.choose ((i.val : ℝ) + 4 * (j.val : ℝ) + 3) (4 * j.val + 3) +
      Ring.choose (-(i.val : ℝ) + 4 * (j.val : ℝ) + 3) (4 * j.val + 3)).det

/-- The rising factorial, including the empty product at length zero. -/
noncomputable def KKSConjecture21.rising (x : ℝ) (length : ℕ) : ℝ :=
  ∏ k ∈ Finset.range length, (x + (k : ℝ))

/-- The correction factor in (10.1), by residue modulo four. -/
noncomputable def KKSConjecture21.residueFactor (n : ℕ) : ℝ :=
  match n % 4 with
  | 1 => Real.rpow 5 (3 / 8)
  | 2 => 1
  | 3 => Real.rpow 5 (-1 / 8)
  | _ => 1

/-- Conjecture 21, equation (10.1), in arXiv:2401.08481v1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    KKSConjecture21.det n =
      ((2 : ℝ) ^ (n ^ 2 - n + 1) * (3 : ℝ) ^ (2 * n) *
        Real.rpow 5 (-(5 / 8) * (n : ℝ) ^ 2 + (5 / 4) * (n : ℝ)) *
        (Nat.factorial (2 * n) : ℝ) * KKSConjecture21.rising (2 / 3) n *
        (∏ i ∈ Finset.Icc 1 n,
          (Nat.factorial (6 * i - 4) : ℝ) / (Nat.factorial (5 * i) : ℝ))) /
      ((∏ i ∈ Finset.Icc 1 ((n + 3) / 4), KKSConjecture21.rising (1 / 5) (n + 3 - 4 * i)) *
       (∏ i ∈ Finset.Icc 1 ((n + 2) / 4), KKSConjecture21.rising (2 / 5) (n + 2 - 4 * i)) *
       (∏ i ∈ Finset.Icc 1 ((n + 1) / 4), KKSConjecture21.rising (3 / 5) (n + 1 - 4 * i)) *
       (∏ i ∈ Finset.Icc 1 (n / 4), KKSConjecture21.rising (4 / 5) (n - 4 * i))) *
      KKSConjecture21.residueFactor n
