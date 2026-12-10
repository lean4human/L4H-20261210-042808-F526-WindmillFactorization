import Mathlib.Combinatorics.SimpleGraph.AdjMatrix

open SimpleGraph Matrix

/-- The hub is none. The vertex some (i, j) belongs to blade i. -/
def akbariElahimaneshMiraftabWindmill (d t : ℕ) : SimpleGraph (Option (Fin d × Fin (t - 1))) where
  Adj x y :=
    match x, y with
    | none, none => False
    | none, some _ | some _, none => True
    | some x, some y => x.1 = y.1 ∧ x.2 ≠ y.2
  symm.symm := by
    rintro (_ | x) (_ | y) h
    · exact h
    · trivial
    · trivial
    · exact ⟨h.1.symm, Ne.symm h.2⟩
  loopless.irrefl := by
    rintro (_ | x) h
    · exact h
    · exact h.2 rfl

open scoped Classical

/-- Akbari, Elahimanesh and Miraftab, arXiv:2512.24864v1, §5, item 1. -/
def wishpool_target_prop : Prop :=
  ∀ (d t : ℕ), 1 ≤ d → 3 ≤ t →
    (∃ B C : SimpleGraph (Option (Fin d × Fin (t - 1))),
      B.adjMatrix ℤ * C.adjMatrix ℤ = (akbariElahimaneshMiraftabWindmill d t).adjMatrix ℤ) ↔
      d = 1 ∧ t % 4 = 1
