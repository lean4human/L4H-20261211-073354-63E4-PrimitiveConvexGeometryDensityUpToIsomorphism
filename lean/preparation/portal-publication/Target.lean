import Mathlib

def wishpool_target_prop : Prop :=
  let isGeometry := fun (n : ℕ) (closed : Set (Set (Fin n))) =>
    ∅ ∈ closed ∧
    (∀ A B : Set (Fin n), A ∈ closed → B ∈ closed → A ∩ B ∈ closed) ∧
    (∀ A : Set (Fin n), A ∈ closed → A ≠ Set.univ →
      ∃ x : Fin n, x ∉ A ∧ insert x A ∈ closed)
  let isPrimitive := fun (n : ℕ) (closed : Set (Set (Fin n))) =>
    ¬ ∃ S : Set (Fin n),
      S ≠ Set.univ ∧
      (∃ x y : Fin n, x ∈ S ∧ y ∈ S ∧ x ≠ y) ∧
      (∀ G : Set (Fin n), G ∈ closed → G ∩ S ≠ S → G \ S ∈ closed) ∧
      (∀ G H : Set (Fin n), G ∈ closed → H ∈ closed →
        (G ∩ S).Nonempty → G \ S ∈ closed → (G \ S) ∪ (H ∩ S) ∈ closed)
  let isIsomorphic := fun (n : ℕ) (first second : Set (Set (Fin n))) =>
    ∃ σ : Equiv.Perm (Fin n), ∀ A : Set (Fin n),
      A ∈ first ↔ Set.image (fun x : Fin n => σ x) A ∈ second
  let fraction := fun n : ℕ =>
    let Geometry :=
      {closed : Set (Set (Fin n)) // 0 < n ∧ isGeometry n closed}
    let PrimitiveGeometry :=
      {closed : Set (Set (Fin n)) // 0 < n ∧ isGeometry n closed ∧ isPrimitive n closed}
    let AllClasses := Quot (fun first second : Geometry =>
      isIsomorphic n first.1 second.1)
    let PrimitiveClasses := Quot (fun first second : PrimitiveGeometry =>
      isIsomorphic n first.1 second.1)
    (Nat.card PrimitiveClasses : ℝ) / (Nat.card AllClasses : ℝ)
  Filter.Tendsto fraction Filter.atTop (nhds (1 : ℝ))
