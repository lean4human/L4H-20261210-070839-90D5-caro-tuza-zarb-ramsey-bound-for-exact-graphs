import Mathlib.Combinatorics.SimpleGraph.Copy

open scoped SimpleGraph

/-- A host is exact for a pattern when each induced graph of the pattern's order
is isomorphic to the pattern or the two graphs are incomparable as spanning subgraphs. -/
def caroTuzaZarbExact {k m : ℕ} (H : SimpleGraph (Fin k)) (G : SimpleGraph (Fin m)) : Prop :=
  k ≤ m ∧ ∀ e : Fin k ↪ Fin m,
    Nonempty (H ≃g G.comap e) ∨
      (¬ (H ⊑ G.comap e) ∧ ¬ (G.comap e ⊑ H))

/-- At order `r`, every graph contains the pattern or its complement contains
a clique of the pattern's order. Both copies use ordinary subgraph containment. -/
def caroTuzaZarbRamseyGood {k : ℕ} (H : SimpleGraph (Fin k)) (r : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin r), H ⊑ G ∨ (⊤ : SimpleGraph (Fin k)) ⊑ Gᶜ

/-- Open Problem 2 of arXiv:2605.22077v2. The least Ramsey-good order is
`R(H, Kₖ)`, and the maximum order of an exact host for `H` is `f(H)`. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (H : SimpleGraph (Fin k)), 3 ≤ k → H ≠ ⊤ → H ≠ ⊥ →
    ∀ r : ℕ, caroTuzaZarbRamseyGood H r →
      ∀ (m : ℕ) (G : SimpleGraph (Fin m)), caroTuzaZarbExact H G → m ≤ r
