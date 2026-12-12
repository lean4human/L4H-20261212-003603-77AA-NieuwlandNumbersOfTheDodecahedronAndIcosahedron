import Mathlib

def wishpool_target_prop : Prop :=
  let phi : ℝ := (1 + Real.sqrt 5) / 2
  let signs : Set ℝ := {-1, 1}
  let point : ℝ → ℝ → ℝ → (Fin 3 → ℝ) :=
    fun x y z i => if i = 0 then x else if i = 1 then y else z
  let cyclicVertices : ℝ → ℝ → Set (Fin 3 → ℝ) :=
    fun a b => {v | ∃ s ∈ signs, ∃ t ∈ signs,
      v = point 0 (s * a) (t * b) ∨
      v = point (t * b) 0 (s * a) ∨
      v = point (s * a) (t * b) 0}
  let dodecahedron : Set (Fin 3 → ℝ) :=
    {v | ∃ s ∈ signs, ∃ t ∈ signs, ∃ u ∈ signs, v = point s t u} ∪
      cyclicVertices phi (1 / phi)
  let icosahedron : Set (Fin 3 → ℝ) := cyclicVertices 1 phi
  let shadow : Matrix (Fin 2) (Fin 3) ℝ → Set (Fin 3 → ℝ) → Set (Fin 2 → ℝ) :=
    fun M vertices => convexHull ℝ (Matrix.mulVec M '' vertices)
  let admissible : Set (Fin 3 → ℝ) → Set ℝ :=
    fun vertices => {mu | 0 < mu ∧
      ∃ A B : Matrix (Fin 2) (Fin 3) ℝ, ∃ t : Fin 2 → ℝ,
        A * A.transpose = 1 ∧ B * B.transpose = 1 ∧
        ((fun p : Fin 2 → ℝ => fun i => t i + mu * p i) '' (shadow A vertices)) ⊆
          interior (shadow B vertices)}
  ∃ xi : ℝ,
    (101075 : ℝ) / 100000 < xi ∧ xi < (101085 : ℝ) / 100000 ∧
    2025 * xi ^ 8 - 11970 * xi ^ 6 + 17009 * xi ^ 4 - 9000 * xi ^ 2 + 2000 = 0 ∧
    IsLUB (admissible dodecahedron) xi ∧ IsLUB (admissible icosahedron) xi
