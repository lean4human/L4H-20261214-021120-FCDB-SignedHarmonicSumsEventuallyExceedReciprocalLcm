import Mathlib

def wishpool_target_prop : Prop := (
∃ N : ℕ, 1 ≤ N ∧
  ∀ n : ℕ, N ≤ n →
    ∀ δ : Fin n → ℤ,
      (∀ k, δ k = -1 ∨ δ k = 0 ∨ δ k = 1) →
      let s : ℚ := Finset.univ.sum (fun k : Fin n => (δ k : ℚ) / ((k.val : ℚ) + 1))
      let L : ℕ := (Finset.Icc 1 n).lcm (fun k => k)
      s ≠ 0 → (1 : ℚ) / (L : ℚ) < |s|
)
