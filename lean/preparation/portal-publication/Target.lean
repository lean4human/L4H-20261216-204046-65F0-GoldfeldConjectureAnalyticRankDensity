import Mathlib

private def goldfeldTwist (a b : ℚ) (d : ℤ) : WeierstrassCurve ℚ where
  a₁ := 0
  a₂ := 0
  a₃ := 0
  a₄ := (d : ℚ) ^ 2 * a
  a₆ := (d : ℚ) ^ 3 * b

private def goldfeldParameters (X : ℕ) : Set ℤ :=
  {d | d ≠ 0 ∧ Squarefree d ∧ d.natAbs ≤ X}

private def goldfeldHasAnalyticRank (W : WeierstrassCurve ℚ) (r : ℕ) : Prop :=
  ∃ L : ℂ → ℂ,
    (∀ z : ℂ, AnalyticAt ℂ L z) ∧
    (∀ s : ℂ, (3 / 2 : ℝ) < s.re → L s = W.LSeries s) ∧
    analyticOrderAt L (1 : ℂ) = (r : ENat)

def wishpool_target_prop : Prop :=
  ∀ a b : ℚ, (goldfeldTwist a b 1).Δ ≠ 0 →
    (∀ d : ℤ, d ≠ 0 → Squarefree d →
      ∃ r : ℕ, goldfeldHasAnalyticRank (goldfeldTwist a b d) r) ∧
    (∀ r : ℕ, (r = 0 ∨ r = 1) →
      Filter.Tendsto
        (fun X : ℕ =>
          (Set.ncard {d ∈ goldfeldParameters X |
            goldfeldHasAnalyticRank (goldfeldTwist a b d) r} : ℝ) /
            ((goldfeldParameters X).ncard : ℝ))
        Filter.atTop (nhds (1 / 2 : ℝ)))
