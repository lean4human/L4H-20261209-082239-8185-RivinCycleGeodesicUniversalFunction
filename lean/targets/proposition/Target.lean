import Mathlib

open scoped Topology
open Filter

/-- Rivin's explicit cycle-geodesic matrix, Eq. (2). -/
noncomputable def rivinCycleGamma (n : ℕ) (t : ℝ) : Matrix (Fin n) (Fin n) ℂ := fun j l =>
  (Complex.exp ((2 * Real.pi * t : ℝ) * Complex.I) - 1) /
    ((n : ℂ) * (Complex.exp (((2 * Real.pi * ((l : ℝ) - (j : ℝ) + t)) / n : ℝ) *
      Complex.I) - 1))

noncomputable def rivinCycleRate (n : ℕ) (t : ℝ) : ℝ :=
  -(1 / (n : ℝ)) * Real.log ‖(rivinCycleGamma n t).permanent‖

noncomputable def rivinCycleDelta (t : ℝ) : ℝ := min t (1 - t)

noncomputable def rivinCycleUniversal (t : ℝ) : ℝ :=
  1 - Real.pi * rivinCycleDelta t * Real.cot (Real.pi * rivinCycleDelta t)

/-- Rivin, arXiv:2602.10141v3, §8.4, Open Problem 3, in closed form. -/
noncomputable def wishpool_target_prop : Prop :=
  (∀ t : ℝ, 0 < t → t < 1 → t ≠ 1 / 2 →
    Tendsto (fun n : ℕ => rivinCycleRate n t) atTop (𝓝 (rivinCycleUniversal t))) ∧
  Tendsto (fun m : ℕ => rivinCycleRate (2 * m + 1) (1 / 2)) atTop (𝓝 1)
