# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Caro–Tuza–Zarb Open Problem 2 on the Ramsey bound for exact graphs

## Original statement

    Let $k\ge 3$ and let $H$ be a finite simple graph on $k$ vertices with $H\ne K_k$ and $H\ne E_k$. Let $f(H)$ be the largest order of an $H$-exact graph. Does the inequality
    $$
    f(H)\le R(H,K_k)
    $$
    hold for every such $k$ and $H$?

## Source or original work

    Yair Caro, Zsolt Tuza, and Christina Zarb, Induced/Incomparable versus Ramsey, arXiv:2605.22077v2 (2026), DOI 10.48550/arXiv.2605.22077. arXiv:2605.22077v2, §7 (Conclusion), Open Problem 2, second numbered item.

## Definitions and assumptions

    Write $K_k$ for the complete graph and $E_k$ for the edgeless graph on $k$ vertices. A graph contains another graph if an injective map of vertices preserves edges. The map may send a nonedge to an edge. For two graphs on $k$ vertices, such a copy is spanning.
    
    A finite simple graph $G$ is $H$-exact if $|V(G)|\ge k$ and for each $k$-vertex subset $S\subseteq V(G)$, the induced graph $G[S]$ is either isomorphic to $H$ or incomparable with $H$, meaning neither graph contains the other.
    
    The Ramsey number $R(H,K_k)$ is the least nonnegative integer $r$ such that every simple graph on $r$ vertices contains $H$ or its complement contains $K_k$.
