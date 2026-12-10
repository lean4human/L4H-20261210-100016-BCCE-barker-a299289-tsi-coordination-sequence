import Mathlib

def barkerTsiGraph : SimpleGraph (ℤ × ℤ × ℤ) where
  Adj u v :=
    (u.2.2 = v.2.2 ∧ u.2.1 = v.2.1 ∧ (u.1 = v.1 + 1 ∨ v.1 = u.1 + 1)) ∨
    (u.2.2 = v.2.2 ∧ u.1 = v.1 ∧ (u.2.1 = v.2.1 + 1 ∨ v.2.1 = u.2.1 + 1)) ∨
    (v.2.2 = u.2.2 + 1 ∧
      ((v.1 = u.1 ∧ v.2.1 = u.2.1) ∨
       (Even u.2.2 ∧ v.1 = u.1 + 1 ∧ v.2.1 = u.2.1) ∨
       (Odd u.2.2 ∧ v.1 = u.1 ∧ v.2.1 = u.2.1 + 1))) ∨
    (u.2.2 = v.2.2 + 1 ∧
      ((u.1 = v.1 ∧ u.2.1 = v.2.1) ∨
       (Even v.2.2 ∧ u.1 = v.1 + 1 ∧ u.2.1 = v.2.1) ∨
       (Odd v.2.2 ∧ u.1 = v.1 ∧ u.2.1 = v.2.1 + 1)))
  symm := ⟨by
    intro u v h
    rcases h with h | h | h | h
    · exact Or.inl ⟨h.1.symm, h.2.1.symm, h.2.2.symm⟩
    · exact Or.inr (Or.inl ⟨h.1.symm, h.2.1.symm, h.2.2.symm⟩)
    · exact Or.inr (Or.inr (Or.inr h))
    · exact Or.inr (Or.inr (Or.inl h))⟩
  loopless := ⟨by
    intro u h
    rcases h with h | h | h | h <;> omega⟩

noncomputable def barkerTsiShell (n : ℕ) : ℕ := Set.ncard {v | barkerTsiGraph.dist (0, 0, 0) v = n}

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 0 < n → Even n → 2 * barkerTsiShell n = 13 * n ^ 2 + 4) ∧
  (∀ n : ℕ, Odd n → 2 * barkerTsiShell n = 13 * n ^ 2 + 3)
