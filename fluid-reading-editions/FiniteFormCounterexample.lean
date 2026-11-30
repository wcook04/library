module
prelude
public import Init.Data.Rat.Lemmas

public section

set_option warningAsError true

namespace FluidsReader

/-- Moment of `t^n` on `[0,1]`, given by polynomial antidifferentiation. -/
def moment (n : Nat) : Rat := 1 / ((n : Rat) + 1)

/-- Moment of `(2 - 3t) t^n` on `[0,1]`. -/
def weightedMoment (n : Nat) : Rat := 2 * moment n - 3 * moment (n + 1)

/-- Exact moment form of the integral of `(2 - 3t) (a + bt)^2` on `[0,1]`. -/
def affineForm (a b : Rat) : Rat :=
  weightedMoment 0 * a ^ 2 + 2 * weightedMoment 1 * a * b + weightedMoment 2 * b ^ 2

/-- The `1` and `t - 1/2` components of `t` are unweighted-orthogonal.
The two diagonal contributions are positive, while the weighted mixed term
makes the form negative on `t`. -/
theorem orthogonalSplit_has_negative_weightedForm :
    moment 1 - moment 0 / 2 = 0 ∧
    weightedMoment 0 = 1 / 2 ∧
    affineForm (1 / 2) 0 = 1 / 8 ∧
    affineForm (-1 / 2) 1 = 1 / 24 ∧
    affineForm 0 1 - affineForm (1 / 2) 0 - affineForm (-1 / 2) 1 = -1 / 4 ∧
    affineForm 0 1 = -1 / 12 ∧
    0 < affineForm (1 / 2) 0 ∧ 0 < affineForm (-1 / 2) 1 ∧ affineForm 0 1 < 0 := by
  decide +kernel

/-- Strict positivity on every nonzero retained constant coexists with a
negative direction in the two-dimensional affine space. -/
theorem retained_constants_positive_affine_form_indefinite :
    (∀ a : Rat, a ≠ 0 → 0 < affineForm a 0) ∧ ∃ b : Rat, affineForm 0 b < 0 := by
  refine ⟨?_, ⟨1, by decide +kernel⟩⟩
  intro a ha
  have squarePositive : 0 < a ^ (2 : Nat) := by
    cases Rat.le_total (a := 0) (b := a) with
    | inl nonnegative => exact Rat.pow_pos (Rat.lt_of_le_of_ne nonnegative (Ne.symm ha))
    | inr nonpositive =>
      have negative := Rat.lt_of_le_of_ne nonpositive ha
      have zeroNeg : -(0 : Rat) = 0 := by decide +kernel
      have negPositive : 0 < -a := by
        simpa only [zeroNeg] using Rat.neg_lt_neg negative
      have sameSquare : (-a) ^ (2 : Nat) = a ^ (2 : Nat) := by
        simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul, Rat.neg_mul,
          Rat.mul_neg, Rat.neg_neg]
      rw [← sameSquare]
      exact Rat.pow_pos negPositive
  have hCoefficient : weightedMoment 0 = 1 / 2 := by decide +kernel
  have zeroSquare : (0 : Rat) ^ (2 : Nat) = 0 := by decide +kernel
  simp only [affineForm, hCoefficient, zeroSquare, Rat.mul_zero, Rat.add_zero]
  exact Rat.mul_pos (by decide +kernel) squarePositive

#print axioms FluidsReader.orthogonalSplit_has_negative_weightedForm
#print axioms FluidsReader.retained_constants_positive_affine_form_indefinite

end FluidsReader
