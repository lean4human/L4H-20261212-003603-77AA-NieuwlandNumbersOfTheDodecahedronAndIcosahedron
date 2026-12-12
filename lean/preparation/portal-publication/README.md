# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Nieuwland numbers of the regular dodecahedron and icosahedron

## Original statement

    Let $D$ be a regular dodecahedron and $I$ a regular icosahedron. Let $\xi$ be the unique real root in $(1.01075,1.01085)$ of the equation
    
    $$
    2025x^8-11970x^6+17009x^4-9000x^2+2000=0.
    $$
    
    The stated interval isolates the root reported as $\xi\approx 1.0108$ in both sources. Prove or disprove the conjecture
    
    $$
    \nu(D)=\nu(I)=\xi.
    $$

## Source or original work

    In their 2022 extended abstract on solving Rupert’s problem algorithmically, Jakob Steininger and Sergey Yurkevich report constructions for the dodecahedron and icosahedron in Figures Three and Four. Their findings suggest that the same scale, given by a root of their polynomial, may be optimal for both solids. The authors state the exact conjecture in Equation Three of their 2026 preprint The Nieuwland number of the Octahedron, citing the extended abstract. The first item of Section Three records the conjecture as open in that version.

## Definitions and assumptions

    For a convex polyhedron with vertex set $V\subset\mathbb R^3$, put $S_M(V)=\operatorname{conv}\{Mv:v\in V\}$. Here $M$ ranges over all real $2\times3$ matrices with $MM^{\mathsf T}=I_2$, where $I_2$ is the identity matrix. The Nieuwland number is
    
    $$
    \nu(V)=\sup\left\{\mu\in\mathbb R_{>0}\,\middle|\,
    \exists A,B,\ \exists t\in\mathbb R^2,\quad
    t+\mu S_A(V)\subseteq\operatorname{int}\bigl(S_B(V)\bigr)
    \right\}.
    $$
    
    The two projection matrices $A,B$ are chosen independently from the stated range. The interior is the open interior in the whole plane. We write $\nu(D)$ and $\nu(I)$ for the numbers of their respective vertex sets.
    
    Let $\phi=(1+\sqrt5)/2$ and let $C(a,b)$ consist of the three cyclic coordinate permutations of $(0,\pm a,\pm b)$ with independent signs. The two solids can be represented by
    
    $$
    V_D=\{(\pm1,\pm1,\pm1)\}\cup C(\phi,\phi^{-1}),
    \qquad V_I=C(1,\phi).
    $$
    
    The signs in the first set are also independent. These coordinates fix representatives up to similarity, which preserves the Nieuwland number.
