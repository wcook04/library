module
prelude
public import Init.Data.Rat.Lemmas

public section

set_option warningAsError true

namespace FluidsReader

abbrev RationalVector3 := Rat × Rat × Rat

/-- Dot product in the preceding wave's orthonormal frame. -/
def dot (u v : RationalVector3) : Rat :=
  u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- The displayed launch gradient at `ν = 1`, `σ = 2S²`, `η = ε`. -/
def launchGradient (s ε : Rat) (u : RationalVector3) : RationalVector3 :=
  (u.2.1, 2 * s * s * u.1, ε * u.2.1)

/-- The unnormalized inherited pairings at launch. Normalizing the second
frame vector divides the first pairing by `n`; normalizing both vectors in
the third pairing divides it by `n²`. Since `n > 0`, the signs are preserved. -/
theorem inverse_launch_tilt_flips_third_pairing (s ε r : Rat)
    (inverseTilt : s * r = 1) :
    dot (0, 0, 1) (launchGradient s ε (-r, 1, 0)) = ε ∧
    dot (-1, -r, 0) (launchGradient s ε (-r, 1, 0)) = 1 ∧
    dot (-1, 0, 0) (launchGradient s ε (0, 1, 0)) = -1 := by
  have tiltContribution : r * (2 * s * s * r) = 2 := by
    calc
      r * (2 * s * s * r) = r * (2 * (s * (s * r))) := by
        simp only [Rat.mul_assoc]
      _ = r * (2 * s) := by rw [inverseTilt, Rat.mul_one]
      _ = (2 * s) * r := Rat.mul_comm _ _
      _ = 2 := by rw [Rat.mul_assoc, inverseTilt, Rat.mul_one]
  refine ⟨?_, ?_, ?_⟩
  · simp only [dot, launchGradient, Rat.zero_mul, Rat.zero_add,
      Rat.one_mul, Rat.mul_one]
  · simp only [dot, launchGradient, Rat.mul_one, Rat.zero_mul, Rat.add_zero,
      Rat.neg_mul, Rat.mul_neg, Rat.neg_neg, tiltContribution] <;> decide +kernel
  · simp only [dot, launchGradient, Rat.mul_one, Rat.zero_mul, Rat.mul_zero,
      Rat.add_zero]

/-- The new wave's strain `a ⊗ k` acts by `x ↦ a (k · x)`. -/
def waveStrain (a k x : RationalVector3) : RationalVector3 :=
  let factor := dot k x
  (a.1 * factor, a.2.1 * factor, a.2.2 * factor)

/-- The strain acts on the normal and annihilates every
transverse direction, including its own wave amplitude. -/
theorem wave_strain_annihilates_transverse (a k x : RationalVector3)
    (transverse : dot k x = 0) : waveStrain a k x = (0, 0, 0) := by
  simp only [waveStrain, transverse, Rat.mul_zero]

#print axioms FluidsReader.inverse_launch_tilt_flips_third_pairing
#print axioms FluidsReader.wave_strain_annihilates_transverse

end FluidsReader
