import Mathlib

universe u

/-- The least cardinality of a palette that admits a proper coloring. -/
def taylorHasChromaticCardinal {V : Type u} (G : SimpleGraph V) (c : Cardinal.{u}) :
    Prop :=
  Nonempty (G.Coloring c.out) ∧
    ∀ d : Cardinal.{u}, d < c → ¬ Nonempty (G.Coloring d.out)

/-- Every finite vertex restriction admits an injective edge-preserving map into G. -/
def taylorFiniteSubgraphsOccur {V W : Type u} (H : SimpleGraph W) (G : SimpleGraph V) :
    Prop :=
  ∀ (n : ℕ) (e : Fin n ↪ W), ∃ f : Fin n ↪ V,
    ∀ i j : Fin n, H.Adj (e i) (e j) → G.Adj (f i) (f j)

def wishpool_target_prop : Prop :=
  ∀ (κ : Cardinal.{u}) (V : Type u) (G : SimpleGraph V),
    Cardinal.aleph0 < κ → taylorHasChromaticCardinal G κ →
    ∀ m : Cardinal.{u}, ∃ (W : Type u) (H : SimpleGraph W),
      taylorHasChromaticCardinal H m ∧ taylorFiniteSubgraphsOccur H G
