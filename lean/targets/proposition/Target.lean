import Mathlib

/-- A tournament has no loops and exactly one arc between distinct vertices. -/
def coreglianoIsTournament {N : ℕ} (arc : Fin N → Fin N → Prop) : Prop :=
  (∀ x, ¬ arc x x) ∧
    (∀ x y, x ≠ y → (arc x y ↔ ¬ arc y x))

/-- The carousel on \(2k+1\) vertices, oriented by forward cyclic distance. -/
def coreglianoCarouselArc (k : ℕ) (x y : Fin (2 * k + 1)) : Prop :=
  let step := (y.val + (2 * k + 1) - x.val) % (2 * k + 1)
  1 ≤ step ∧ step ≤ k

/-- Each vertex subset inducing the pattern is counted once. -/
noncomputable def coreglianoInducedDensity {m N : ℕ}
    (patternArc : Fin m → Fin m → Prop) (hostArc : Fin N → Fin N → Prop) : ℝ := by
  classical
  let copies := ((Finset.univ : Finset (Fin N)).powersetCard m).filter fun vertices =>
    ∃ f : Fin m ≃ {v : Fin N // v ∈ vertices},
      ∀ x y, patternArc x y ↔ hostArc (f x).val (f y).val
  exact (copies.card : ℝ) / (Nat.choose N m : ℝ)

/-- The maximum density among tournaments of a fixed order. -/
noncomputable def coreglianoMaximumDensity (k N : ℕ) : ℝ :=
  sSup {d : ℝ | ∃ arc : Fin N → Fin N → Prop,
    coreglianoIsTournament arc ∧ d = coreglianoInducedDensity (coreglianoCarouselArc k) arc}

/-- Conjecture 5.4 in inducibility form. The maxima decrease with host order. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ,
    sInf {d : ℝ | ∃ N : ℕ, 2 * k + 1 ≤ N ∧ d = coreglianoMaximumDensity k N} =
      (1 : ℝ) / 4 ^ k
