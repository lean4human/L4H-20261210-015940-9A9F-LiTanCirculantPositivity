import Mathlib

open Matrix
open scoped ComplexOrder

private noncomputable def liTanCirculantCoefficient (n : ℕ) [NeZero n]
    (H : Matrix (Fin n) (Fin n) ℂ) (k : ℕ) : ℂ :=
  (((∏ l : Fin n, ‖H l (l + Fin.ofNat n k)‖) ^ ((1 : ℝ) / n) : ℝ) : ℂ) *
    Complex.exp (Complex.I * (((∑ l : Fin n, Complex.arg (H l (l + Fin.ofNat n k))) / n : ℝ) : ℂ))

private noncomputable def liTanCirculantTransform (n : ℕ) [NeZero n]
    (H : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  ∑ k ∈ Finset.range n, liTanCirculantCoefficient n H k •
    (Matrix.of (fun i j : Fin n => if j = i + 1 then (1 : ℂ) else 0)) ^ k

/-- The Li–Tan positivity claim for complex correlation matrices of positive order. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) [NeZero n] (H : Matrix (Fin n) (Fin n) ℂ), H.PosSemidef → (∀ i, H i i = 1) →
    (liTanCirculantTransform n H).PosSemidef
