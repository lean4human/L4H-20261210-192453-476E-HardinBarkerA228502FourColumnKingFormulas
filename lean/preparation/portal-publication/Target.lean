import Mathlib.Data.Nat.Dist
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic

/-- Counts boards with an occupied upper-left cell and king-move exclusion. -/
def hardinA228502Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin n × Fin 4 → Bool =>
    (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = true) ∧
    ∀ p q : Fin n × Fin 4, p ≠ q →
      max (Nat.dist p.1.val q.1.val) (Nat.dist p.2.val q.2.val) = 1 →
      ¬ (A p = true ∧ A q = true))).card

open PowerSeries

/-- The signed recurrence and the generating series identity with the denominator cleared. -/
def wishpool_target_prop : Prop :=
    (∀ n : ℕ, 5 ≤ n → (hardinA228502Count n : ℤ) =
      2 * (hardinA228502Count (n - 1) : ℤ) + 7 * (hardinA228502Count (n - 2) : ℤ) -
        2 * (hardinA228502Count (n - 3) : ℤ) - 3 * (hardinA228502Count (n - 4) : ℤ)) ∧
    (1 - 2 * X - 7 * X ^ 2 + 2 * X ^ 3 + 3 * X ^ 4) *
      (PowerSeries.mk fun n => (hardinA228502Count n : ℤ)) = X * (1 - X) * (3 + 2 * X)
