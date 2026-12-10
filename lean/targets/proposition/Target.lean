import Mathlib

def wishpool_target_prop : Prop :=
  ∃ k : ℕ, 0 < k ∧
    IsLUB
      {r : ℝ | ∃ (G : Type) (groupG : Group G),
        letI := groupG
        Finite G ∧ ¬ Group.IsSolvable G ∧
          r = (Nat.card {g : G // orderOf g ∣ k} : ℝ) / (Nat.card G : ℝ)}
      (1 / 2 : ℝ)
