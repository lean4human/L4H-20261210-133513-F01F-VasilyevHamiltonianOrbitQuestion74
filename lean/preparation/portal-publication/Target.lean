import Mathlib.Data.Set.Basic
import Mathlib.Logic.Function.Iterate

open scoped Function

/-- The positive integers inside the natural numbers. -/
def VasilyevQuestion74.P : Set ℕ := {x | 0 < x}

/-- The ceiling of three halves, expressed using natural division. -/
def VasilyevQuestion74.U (x : ℕ) : ℕ := (3 * x + 1) / 2

/-- The ceiling of one half, expressed using natural division. -/
def VasilyevQuestion74.D (x : ℕ) : ℕ := (x + 1) / 2

/-- The step at a vertex is chosen by its membership in S. -/
noncomputable def VasilyevQuestion74.T (S : Set ℕ) (x : ℕ) : ℕ := by
  classical
  exact if x ∈ S then VasilyevQuestion74.U x else VasilyevQuestion74.D x

/-- The existence proposition asked in Question 7.4 of arXiv:2611.20344v2. -/
def wishpool_target_prop : Prop :=
  ∃ S : Set ℕ, S ⊆ VasilyevQuestion74.P ∧
    ∀ x : ℕ, x ∈ VasilyevQuestion74.P →
      ∃ n : ℕ, (VasilyevQuestion74.T S)^[n] 1 = x
