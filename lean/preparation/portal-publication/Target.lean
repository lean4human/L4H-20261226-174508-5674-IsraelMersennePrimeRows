import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Nat.Prime.Defs

def israelConcat (k j : ℕ) : ℕ :=
  let r : ℕ := 2 ^ j - 1
  (2 ^ k - 1) * 10 ^ (Nat.digits 10 r).length + r

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k → ∀ B : ℕ, ∃ j : ℕ, B < j ∧ (israelConcat k j).Prime
