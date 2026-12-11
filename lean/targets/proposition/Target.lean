import Mathlib

def wishpool_target_prop : Prop :=
  let swap (u : List Nat) (positions : Nat × Nat) : List Nat :=
    (u.set positions.1 (u.getD positions.2 0)).set positions.2 (u.getD positions.1 0)
  let cover (u : List Nat) (positions : Nat × Nat) : Prop :=
    let a := positions.1
    let b := positions.2
    a < b ∧ b < u.length ∧ u.getD a 0 < u.getD b 0 ∧
      ∀ c : Nat, a < c → c < b → ¬ (u.getD a 0 < u.getD c 0 ∧ u.getD c 0 < u.getD b 0)
  let chain (u w : List Nat) (steps : List (Nat × Nat)) : Prop :=
    steps.foldl swap u = w ∧
      ∀ i : Fin steps.length,
        cover ((steps.take i.val).foldl swap u) (steps.getD i.val (0, 0))
  let hasMonomial (n : Nat) (steps : List (Nat × Nat)) (exponents : List Nat) : Prop :=
    ∃ choices : Fin steps.length → Fin (n - 1),
      (∀ i : Fin steps.length,
        let positions := steps.getD i.val (0, 0)
        positions.1 ≤ (choices i).val ∧ (choices i).val < positions.2) ∧
      exponents = List.ofFn (fun variableIndex : Fin (n - 1) =>
        ((List.ofFn choices).filter fun chosen => decide (chosen = variableIndex)).length)
  let badPair (n : Nat) (u w : List Nat) : Prop :=
    (∃ steps, chain u w steps) ∧
      ¬ ∃ steps, chain u w steps ∧
        ∀ exponents, hasMonomial n steps exponents ↔
          ∃ other, chain u w other ∧ hasMonomial n other exponents
  let containsPattern (w pat : List Nat) : Prop :=
    ∃ positions : Fin pat.length → Fin w.length,
      StrictMono positions ∧
        ∀ i j : Fin pat.length,
          w.getD (positions i).val 0 < w.getD (positions j).val 0 ↔
            pat.getD i.val 0 < pat.getD j.val 0
  let patterns : List (List Nat) :=
    [[4, 2, 3, 1],
     [5, 4, 1, 6, 3, 2],
     [5, 2, 7, 6, 1, 4, 3],
     [5, 4, 7, 2, 1, 6, 3],
     [5, 4, 8, 2, 1, 10, 9, 3, 7, 6],
     [5, 4, 8, 2, 10, 1, 9, 3, 7, 6],
     [6, 4, 8, 2, 1, 10, 9, 3, 7, 5],
     [6, 4, 8, 2, 10, 1, 9, 3, 7, 5]]
  ∀ (n : Nat) (w : List Nat),
    let values := (List.range n).map Nat.succ
    w.Perm values →
      ((∃ u : List Nat, u.Perm values ∧ badPair n u w) ↔
        ∃ pat ∈ patterns, containsPattern w pat)
