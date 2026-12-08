import Mathlib

/-- The complex span of all pairwise products in a bilinear algebra. -/
def KMVConjecture4.productSpan {A : Type} [AddCommGroup A] [Module ℂ A]
    (μ : A →ₗ[ℂ] A →ₗ[ℂ] A) : Submodule ℂ A :=
  Submodule.span ℂ {z | ∃ x y, μ x y = z}

/-- Simplicity means that the square is nonzero and every two-sided ideal is trivial. -/
def KMVConjecture4.IsSimple {A : Type} [AddCommGroup A] [Module ℂ A]
    (μ : A →ₗ[ℂ] A →ₗ[ℂ] A) : Prop :=
  productSpan μ ≠ ⊥ ∧
    ∀ I : Submodule ℂ A,
      (∀ x ∈ I, ∀ y, μ x y ∈ I ∧ μ y x ∈ I) → I = ⊥ ∨ I = ⊤

/-- The carrier of the full group of complex-linear algebra automorphisms. -/
def KMVConjecture4.Aut {A : Type} [AddCommGroup A] [Module ℂ A]
    (μ : A →ₗ[ℂ] A →ₗ[ℂ] A) : Type :=
  {f : A ≃ₗ[ℂ] A // ∀ x y, f (μ x y) = μ (f x) (f y)}

/-- Kaygorodov–Martín González–Viruel, arXiv:2610.22248v1, §2.3, Conjecture 4. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∀ (A : Type) [AddCommGroup A] [Module ℂ A] [FiniteDimensional ℂ A]
      (ι : Type) [Fintype ι] (μ : A →ₗ[ℂ] A →ₗ[ℂ] A) (b : Module.Basis ι ℂ A),
      Module.finrank ℂ A = n →
      (∀ i j, i ≠ j → μ (b i) (b j) = 0) →
      (∀ x y, μ x y = μ y x) →
      KMVConjecture4.IsSimple μ →
      Finite (KMVConjecture4.Aut μ) ∧
        Nat.card (KMVConjecture4.Aut μ) ≤ max n.factorial (n * (2 ^ n - 1))) ∧
    (∃ μ : (Fin n → ℂ) →ₗ[ℂ] (Fin n → ℂ) →ₗ[ℂ] (Fin n → ℂ),
      Module.finrank ℂ (Fin n → ℂ) = n ∧
      (∀ x y, μ x y = μ y x) ∧
      (∃ b : Module.Basis (Fin n) ℂ (Fin n → ℂ), ∀ i j, i ≠ j → μ (b i) (b j) = 0) ∧
      KMVConjecture4.IsSimple μ ∧ Finite (KMVConjecture4.Aut μ) ∧
        Nat.card (KMVConjecture4.Aut μ) = max n.factorial (n * (2 ^ n - 1)))
