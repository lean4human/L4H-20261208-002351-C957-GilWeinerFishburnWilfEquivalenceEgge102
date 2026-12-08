import Mathlib

/-- Fishburn permutations avoid the bivincular pattern (231, {1}, {1}).
    The equality of value differences is unchanged by zero-based indexing. -/
def EggeFishburn102.IsFishburn {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j k : Fin n, i.val + 1 = j.val → j < k →
    ¬ ((π i).val = (π k).val + 1 ∧ π i < π j)

/-- Classical pattern containment via increasing positions and relative order. -/
def EggeFishburn102.Occurs {n : ℕ} (pattern : Fin 4 → ℕ) (π : Equiv.Perm (Fin n)) : Prop :=
  ∃ positions : Fin 4 → Fin n, StrictMono positions ∧
    ∀ i j : Fin 4, π (positions i) < π (positions j) ↔ pattern i < pattern j

/-- The length-n Fishburn permutations avoiding the given classical pattern. -/
noncomputable def EggeFishburn102.avoiders (n : ℕ) (pattern : Fin 4 → ℕ) :
    Finset (Equiv.Perm (Fin n)) := by
  classical
  exact Finset.univ.filter (fun π => EggeFishburn102.IsFishburn π ∧ ¬ EggeFishburn102.Occurs pattern π)

/-- Gil and Weiner's conjecture as stated in Egge, arXiv:2208.01484v1,
    Conjecture 10.2. The natural-number parameter includes zero. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (EggeFishburn102.avoiders n ![2, 4, 1, 3]).card =
      (EggeFishburn102.avoiders n ![2, 4, 3, 1]).card ∧
    (EggeFishburn102.avoiders n ![2, 4, 3, 1]).card =
      (EggeFishburn102.avoiders n ![3, 2, 4, 1]).card
