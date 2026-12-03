import Mathlib.Combinatorics.SimpleGraph.Hamiltonian
import Mathlib.Data.Set.Card

/-!
# Counting non-Hamiltonian quintic graphs of order twenty

Source: https://mathoverflow.net/questions/450436 (Licheng Zhang).
Contributor: @yulisys7, with OpenAI Codex.

The count is up to graph isomorphism. Two-connected means that deleting
any one vertex preserves connectivity, and includes graphs of higher
vertex connectivity. The source asks for an exact number; 27 is the
answer proposed by our enumeration.
-/

namespace OMA.S_mo_450436

abbrev Graph := SimpleGraph (Fin 20)

def Eligible (G : Graph) : Prop :=
  G.Connected ∧
    (∀ v : Fin 20, (G.induce {w : Fin 20 | w ≠ v}).Connected) ∧
    (∀ v : Fin 20, (G.neighborSet v).ncard = 5) ∧
    ¬ ∃ (v : Fin 20) (p : G.Walk v v), p.IsHamiltonianCycle

theorem main :
    ∃ representatives : Fin 27 → Graph,
      (∀ i, Eligible (representatives i)) ∧
      (∀ i j, Nonempty (SimpleGraph.Iso (representatives i) (representatives j)) → i = j) ∧
      (∀ G : Graph, Eligible G → ∃ i, Nonempty (SimpleGraph.Iso G (representatives i))) := by
  sorry

end OMA.S_mo_450436
