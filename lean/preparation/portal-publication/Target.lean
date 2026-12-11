import Mathlib

open scoped ComplexOrder

def wishpool_target_prop : Prop :=
  let detects : ℕ → ℕ → Prop := fun d m =>
    ∃ (hm : 0 < m) (U : Fin m → Matrix (Fin d) (Fin d) ℂ) (s : Fin d)
      (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ),
      let transposeB : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
        fun x y => ρ (x.1, y.2) (y.1, x.2)
      let projector (a : Fin m) (i : Fin d) : Matrix (Fin d) (Fin d) ℂ :=
        Matrix.vecMulVec (fun x => U a x i) (star (fun x => U a x i))
      let shifted : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
        Finset.univ.sum fun l : Fin d => Matrix.single (l, l + s) (l, l + s) (1 : ℂ)
      let unshifted : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
        (Finset.univ.filter fun a : Fin m => a.val ≠ 0).sum fun a =>
          Finset.univ.sum fun i : Fin d =>
            Matrix.kronecker (projector a i) ((projector a i).map (star : ℂ → ℂ))
      let witness : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
        (((d : ℂ) + (m : ℂ) - 1) / (d : ℂ)) • 1 - shifted - unshifted
      (∀ a, U a ∈ Matrix.unitaryGroup (Fin d) ℂ) ∧
      U ⟨0, hm⟩ = 1 ∧
      (∀ a b, a ≠ b → ∀ i j,
        ‖(Matrix.conjTranspose (U a) * U b) i j‖ ^ 2 = 1 / (d : ℝ)) ∧
      ρ.PosSemidef ∧ Matrix.trace ρ = 1 ∧ transposeB.PosSemidef ∧
      (Matrix.trace (witness * ρ)).re < 0
  ∃ minimum : ℕ → ℕ,
    Nat.Partrec (fun d => Part.some (minimum d)) ∧
    ∀ d : ℕ, 0 < d →
      (minimum d = 0 ∧ ∀ m : ℕ, ¬ detects d m) ∨
      (detects d (minimum d) ∧ ∀ m : ℕ, detects d m → minimum d ≤ m)
