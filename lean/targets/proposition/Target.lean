import Mathlib

open Filter
open scoped Topology Matrix.Norms.L2Operator

/-- The path adjacency matrix. An index `i` has paper label `i.val + 1`. -/
noncomputable def PathDoubleBlowUpPGST.pathAdj (n : ℕ) : Matrix (Fin n) (Fin n) ℂ :=
  fun i j => if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0

/-- Two copies of each path vertex, with adjacency inherited from the path. -/
noncomputable def PathDoubleBlowUpPGST.doubleBlowUp (n : ℕ) : Matrix (Fin 2 × Fin n) (Fin 2 × Fin n) ℂ :=
  fun a b => PathDoubleBlowUpPGST.pathAdj n a.2 b.2

/-- PGST for the adjacency-matrix walk `exp(isA)`, with real times indexed by `ℕ`. -/
def PathDoubleBlowUpPGST.PGST {V : Type*} [Fintype V] [DecidableEq V]
    (A : Matrix V V ℂ) (a b : V) : Prop :=
  ∃ τ : ℕ → ℝ, Tendsto (fun k => ‖NormedSpace.exp ((-(τ k)) • ((-Complex.I) • A)) a b‖)
    atTop (𝓝 1)

/-- Bhattacharjya–Monterde–Pal, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ t r : ℕ, 2 ≤ t → r.Prime → Odd r →
    ∀ u : Fin (2 ^ t * r - 1), 2 ^ (t - 1) ∣ u.val + 1 →
      ¬ PathDoubleBlowUpPGST.PGST (PathDoubleBlowUpPGST.doubleBlowUp (2 ^ t * r - 1))
        (0, u) (1, u)
