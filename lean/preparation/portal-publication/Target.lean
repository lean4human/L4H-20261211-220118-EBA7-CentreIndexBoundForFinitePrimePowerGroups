import Mathlib

def wishpool_target_prop : Prop :=
  ∃ bound : ℕ → ℕ,
    ∀ (p : ℕ), p.Prime →
      ∀ (G : Type) [Group G] [Finite G],
        (∃ n : ℕ, Nat.card G = p ^ n) →
        (∀ H : Subgroup G, H ≠ ⊤ → H < Subgroup.normalizer (H : Set G)) →
        let Normalizers := {N : Subgroup G //
          ∃ H : Subgroup G, N = Subgroup.normalizer (H : Set G)}
        let NormalizerClasses := Quot (fun (M N : Normalizers) =>
          ∃ g : G, ∀ x : G, x ∈ M.val ↔ g * x * g⁻¹ ∈ N.val)
        let omega := Nat.card NormalizerClasses
        omega < Nat.card Normalizers →
          Nat.card (G ⧸ Subgroup.center G) ≤ bound omega
