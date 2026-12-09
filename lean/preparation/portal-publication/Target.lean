import Mathlib

open scoped BigOperators

/-- The pairs label the modes in Kurzyński's nine measurement contexts. -/
def KurzynskiEighteenMode.modes : Finset (ℕ × ℕ) :=
  {(1, 2), (1, 6), (1, 7), (1, 8), (2, 3), (2, 8), (2, 9), (3, 4), (3, 7),
    (3, 9), (4, 5), (4, 7), (4, 8), (5, 6), (5, 8), (5, 9), (6, 7), (6, 9)}

/-- Each context has total occupation `n` under the same function `occupation`. -/
def KurzynskiEighteenMode.IsAssignment (n : ℕ) (occupation : ℕ × ℕ → ℕ) : Prop :=
  ∀ i ∈ Finset.Icc 1 9,
    ∑ p ∈ KurzynskiEighteenMode.modes.filter (fun p => p.1 = i ∨ p.2 = i), occupation p = n

def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 2 < n ∧ ¬ ∃ occupation, KurzynskiEighteenMode.IsAssignment n occupation
