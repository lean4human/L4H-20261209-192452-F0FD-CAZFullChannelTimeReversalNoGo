import Mathlib

open scoped ComplexOrder MatrixOrder

abbrev ChannelTimeReversal.MatrixMap (d : ℕ) :=
  Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ

/-- Tensor a matrix map with the identity on an auxiliary matrix algebra. -/
noncomputable def ChannelTimeReversal.tensorIdentity {d : ℕ}
    (Φ : ChannelTimeReversal.MatrixMap d) (n : ℕ) :
    Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ →ₗ[ℂ]
      Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ :=
  let systemBasis := Matrix.stdBasis ℂ (Fin d) (Fin d)
  let auxiliaryBasis := Matrix.stdBasis ℂ (Fin n) (Fin n)
  let tensorBasis := Module.Basis.tensorProduct systemBasis auxiliaryBasis
  let coefficients := LinearMap.toMatrix tensorBasis tensorBasis
    (TensorProduct.map Φ (LinearMap.id : ChannelTimeReversal.MatrixMap n))
  let reindex := Equiv.prodProdProdComm (Fin d) (Fin d) (Fin n) (Fin n)
  let jointBasis := Matrix.stdBasis ℂ (Fin d × Fin n) (Fin d × Fin n)
  Matrix.toLin jointBasis jointBasis (Matrix.reindex reindex reindex coefficients)

def ChannelTimeReversal.IsCPTP {d : ℕ} (Φ : ChannelTimeReversal.MatrixMap d) : Prop :=
  (∀ (n : ℕ) ⦃X : Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ⦄,
    X.PosSemidef → (ChannelTimeReversal.tensorIdentity Φ n X).PosSemidef) ∧
  (∀ X, Matrix.trace (Φ X) = Matrix.trace X)

def ChannelTimeReversal.IsChannelSymmetry {d : ℕ}
    (S : ChannelTimeReversal.MatrixMap d → ChannelTimeReversal.MatrixMap d) : Prop :=
  Set.BijOn S {Φ | ChannelTimeReversal.IsCPTP Φ} {Φ | ChannelTimeReversal.IsCPTP Φ} ∧
    ∀ Φ Ψ, ChannelTimeReversal.IsCPTP Φ → ChannelTimeReversal.IsCPTP Ψ →
      ∀ p : ℝ, 0 ≤ p → p ≤ 1 →
        S ((p : ℂ) • Φ + ((1 - p : ℝ) : ℂ) • Ψ) =
          (p : ℂ) • S Φ + ((1 - p : ℝ) : ℂ) • S Ψ

noncomputable def ChannelTimeReversal.unitaryChannel {d : ℕ}
    (U : Matrix (Fin d) (Fin d) ℂ) : ChannelTimeReversal.MatrixMap d :=
  LinearMap.mulRight ℂ (star U) ∘ₗ LinearMap.mulLeft ℂ U

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ S, ChannelTimeReversal.IsChannelSymmetry (d := d) S →
    (¬ ∀ U ∈ Matrix.unitaryGroup (Fin d) ℂ,
      S (ChannelTimeReversal.unitaryChannel U) = ChannelTimeReversal.unitaryChannel (star U)) ∧
    (¬ ∀ U ∈ Matrix.unitaryGroup (Fin d) ℂ,
      S (ChannelTimeReversal.unitaryChannel U) = ChannelTimeReversal.unitaryChannel U.transpose)
