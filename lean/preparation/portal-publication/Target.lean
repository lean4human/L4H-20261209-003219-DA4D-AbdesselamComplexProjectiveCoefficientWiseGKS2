import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Nat.Choose.Basic

open MeasureTheory
open scoped BigOperators InnerProductSpace

/-- The unit sphere of complex Euclidean space, used as the lift of projective space. -/
abbrev AbdesselamCPSpin (N : ℕ) := Metric.sphere (0 : EuclideanSpace ℂ (Fin N)) 1

/-- One observable for each unordered pair of distinct sites. -/
abbrev AbdesselamCPEdge (p : ℕ) := {e : Fin p × Fin p // e.1 < e.2}

/-- Surface measure obtained from Euclidean volume by taking cones, normalized to mass one. -/
noncomputable def abdesselamCPSphereMeasure (N : ℕ) : Measure (AbdesselamCPSpin N) :=
  let surface := (volume : Measure (EuclideanSpace ℂ (Fin N))).toSphere
  (surface Set.univ)⁻¹ • surface

/-- The free expectation of a monomial in the squared absolute inner products. -/
noncomputable def abdesselamCPMoment {p : ℕ} (N : ℕ)
    (a : AbdesselamCPEdge p → ℕ) : ℝ :=
  ∫ z : Fin p → AbdesselamCPSpin N,
    ∏ e : AbdesselamCPEdge p,
      (‖⟪(z e.1.1).val, (z e.1.2).val⟫_ℂ‖ ^ 2) ^ a e
    ∂Measure.pi (fun _ : Fin p => abdesselamCPSphereMeasure N)

/-- The row-vector product of a coupling multiindex and the interaction exponents. -/
def abdesselamCPCouplingPower {m p : ℕ} (V : Fin m → AbdesselamCPEdge p → ℕ)
    (α : Fin m → ℕ) (e : AbdesselamCPEdge p) : ℕ :=
  ∑ i : Fin m, α i * V i e

/-- Abdesselam's Conjecture 1.1 for the complex projective model, equation (1). -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ), 2 ≤ N → ∀ (p m : ℕ)
    (V : Fin m → AbdesselamCPEdge p → ℕ)
    (a b : AbdesselamCPEdge p → ℕ) (γ : Fin m → ℕ),
    0 ≤ ∑ α : ((i : Fin m) → Fin (γ i + 1)),
      let αV := abdesselamCPCouplingPower V (fun i => (α i).val)
      let βV := abdesselamCPCouplingPower V (fun i => γ i - (α i).val)
      (∏ i : Fin m, (Nat.choose (γ i) (α i).val : ℝ)) *
        (abdesselamCPMoment N (a + b + αV) * abdesselamCPMoment N βV -
         abdesselamCPMoment N (a + αV) * abdesselamCPMoment N (b + βV))
