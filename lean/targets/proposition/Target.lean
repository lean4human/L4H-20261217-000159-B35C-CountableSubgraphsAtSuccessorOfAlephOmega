import Mathlib

open scoped Cardinal Ordinal

universe u

def wishpool_target_prop : Prop :=
    ∃ (V : Type u) (G : SimpleGraph V), Cardinal.mk V = ℵ_ (ω + 1) ∧ G.chromaticCardinal = ℵ₁ ∧
    ∀ (H : G.Subgraph) (_ : Cardinal.mk ↥H.verts = ℵ_ ω), H.coe.chromaticCardinal ≤ ℵ₀
