# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s coordination sequence conjecture for the tsi alternating prism graph (OEIS A299289)

## Original statement

    Let $G$ be the tsi alternating prism graph specified below. For each $n\in\mathbb{N}$, let $a(n)$ be the number of vertices at graph distance exactly $n$ from $(0,0,0)$ in $G$. Prove both formulas.
    
    - For every positive even natural number $n$, $2a(n)=13n^2+4$.
    - For every odd natural number $n$, $2a(n)=13n^2+3$.

## Source or original work

    Colin Barker’s conjectures of 11 February 2018 in N. J. A. Sloane, “Coordination sequence for "tsi" 3D uniform tiling,” OEIS A299289 (2018), FORMULA (%F), the even- and odd-index closed forms.

## Definitions and assumptions

    The vertex set of $G$ is $\mathbb{Z}^3$. Within layer $k$, two vertices are adjacent if one horizontal coordinate differs by $1$ in absolute value and the other is equal. Across consecutive layers, each $(i,j,k)$ is adjacent to $(i,j,k+1)$ and also to $(i+1,j,k+1)$ if $k$ is even, or to $(i,j+1,k+1)$ if $k$ is odd. All edges are undirected and given by these rules.
