# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The eight-pattern conjecture for bad upper endpoints in Bruhat order

## Original statement

    For every size $n$ and every permutation $w\in S_n$, is $w$ bad if and only if it contains at least one of the following eight patterns?
    
    $$
    \begin{gathered}
    (4,2,3,1),\quad (5,4,1,6,3,2),\\
    (5,2,7,6,1,4,3),\quad (5,4,7,2,1,6,3),\\
    (5,4,8,2,1,10,9,3,7,6),\quad (5,4,8,2,10,1,9,3,7,6),\\
    (6,4,8,2,1,10,9,3,7,5),\quad (6,4,8,2,10,1,9,3,7,5).
    \end{gathered}
    $$

## Source or original work

    Kian C. Shah, A counterexample to the conjecture on single-chain Newton polytopes of Postnikov–Stanley polynomials. Conjecture Three dot Three on page six, Table Three on page seven, and the first question of Open Problem Two on page twelve.

## Definitions and assumptions

    Use the strong Bruhat order on $S_n$. A cover swaps entries at positions $a<b$ of a permutation $v$ when $v(a)<v(b)$ and there is no position $c$ with $a<c<b$ and $v(a)<v(c)<v(b)$. Its label is $x_a+\cdots+x_{b-1}$. The weight $m_C$ of a saturated chain $C$ is the product of its cover labels.
    
    For comparable endpoints $u\le w$, write $\ell(v)$ for the inversion count of $v$. The Postnikov–Stanley polynomial is
    $$
    D_u^w=\frac{1}{(\ell(w)-\ell(u))!}\sum_C m_C,
    $$
    where the sum is over all saturated chains from $u$ to $w$. It has a single-chain Newton polytope if some such chain $C$ has $\operatorname{supp}(m_C)=\operatorname{supp}(D_u^w)$, where support means the set of monomial exponent vectors. The permutation $w$ is bad if there exists $u\in S_n$ with $u\le w$ for which this property fails.
    
    The permutation $w$ contains a pattern $\pi\in S_k$ if there exist positions $1\le i_1<\cdots<i_k\le n$ such that $w(i_r)<w(i_s)$ if and only if $\pi(r)<\pi(s)$ for every $r,s\in\{1,\dots,k\}$.
