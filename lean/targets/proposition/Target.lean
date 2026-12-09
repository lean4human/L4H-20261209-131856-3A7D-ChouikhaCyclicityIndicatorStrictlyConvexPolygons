import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

open scoped BigOperators

def ChouikhaCyclicityIndicator.next {n : ℕ} (i : Fin n) : Fin n :=
  ⟨(i.val + 1) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩

noncomputable def ChouikhaCyclicityIndicator.edgeDet (a b c : ℝ × ℝ) : ℝ :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

def ChouikhaCyclicityIndicator.StrictlyConvexBoundary {n : ℕ}
    (v : Fin n → ℝ × ℝ) : Prop :=
  Function.Injective v ∧
    ((∀ i j : Fin n, j ≠ i → j ≠ next i → 0 < edgeDet (v i) (v (next i)) (v j)) ∨
     (∀ i j : Fin n, j ≠ i → j ≠ next i → edgeDet (v i) (v (next i)) (v j) < 0))

noncomputable def ChouikhaCyclicityIndicator.distance (a b : ℝ × ℝ) : ℝ :=
  Real.sqrt ((a.1 - b.1) ^ 2 + (a.2 - b.2) ^ 2)

def ChouikhaCyclicityIndicator.Cyclic {n : ℕ} (v : Fin n → ℝ × ℝ) : Prop :=
  ∃ center : ℝ × ℝ, ∃ radius : ℝ, ∀ i : Fin n, distance (v i) center = radius

noncomputable def ChouikhaCyclicityIndicator.side {n : ℕ}
    (v : Fin n → ℝ × ℝ) (i : Fin n) : ℝ :=
  distance (v (next i)) (v i)

noncomputable def ChouikhaCyclicityIndicator.perimeter {n : ℕ}
    (v : Fin n → ℝ × ℝ) : ℝ :=
  ∑ i : Fin n, side v i

noncomputable def ChouikhaCyclicityIndicator.area {n : ℕ} (v : Fin n → ℝ × ℝ) : ℝ :=
  |∑ i : Fin n, ((v i).1 * (v (next i)).2 - (v i).2 * (v (next i)).1)| / 2

noncomputable def ChouikhaCyclicityIndicator.pseudoArea {n : ℕ}
    (v : Fin n → ℝ × ℝ) : ℝ :=
  let L := perimeter v
  (L ^ 2 / 4) * Real.sqrt (∏ i : Fin n, (1 - 2 * side v i / L))

noncomputable def ChouikhaCyclicityIndicator.ratio {n : ℕ} (v : Fin n → ℝ × ℝ) : ℝ :=
  area v / pseudoArea v

noncomputable def ChouikhaCyclicityIndicator.regularReference (n : ℕ) : ℝ :=
  1 / ((n : ℝ) * Real.tan (Real.pi / (n : ℝ)) * (1 - 2 / (n : ℝ)) ^ ((n : ℝ) / 2))

/-- The displayed implication in Chouikha's §5 for strictly convex polygons. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ v : Fin n → ℝ × ℝ,
    ChouikhaCyclicityIndicator.StrictlyConvexBoundary v →
    ¬ ChouikhaCyclicityIndicator.Cyclic v →
    ChouikhaCyclicityIndicator.ratio v ≤ ChouikhaCyclicityIndicator.regularReference n
