import Mathlib

noncomputable def erdosSelfridge (k : ℕ) : ℕ :=
  sInf {n : ℕ | k + 1 < n ∧
    ∀ p : ℕ, p.Prime → p ≤ k → ¬ (p ∣ n.choose k)}

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ k : ℕ, 2 ≤ k →
    (erdosSelfridge k : ℝ) < Real.exp (C * (Nat.primeCounting k : ℝ))
