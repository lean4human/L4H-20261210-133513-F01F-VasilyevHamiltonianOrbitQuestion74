# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.4 on an orbit from 1 visiting every positive integer

## Original statement

    Does there exist a set $S\subseteq P$ such that the orbit of $1$ under $T_S$ visits every positive integer?
    $$
    \exists S\subseteq P\ \forall x\in P\ \exists n\in\mathbb{Z}_{\ge 0},\quad T_S^n(1)=x.
    $$
    
    Equivalently, does the directed up-down graph $G$ have a ray starting at $1$ that visits each vertex exactly once?

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.4 under “Cycles,” printed and PDF p. 32. The question gives the orbit and spanning ray formulations and the forced prefix of a spanning ray.

## Definitions and assumptions

    Let $P=\{1,2,3,\ldots\}$. For $x\in P$ and a fixed set $S\subseteq P$, define the steps and the map $T_S\colon P\to P$ by
    $$
    U(x)=\left\lceil\frac{3x}{2}\right\rceil,\qquad
    D(x)=\left\lceil\frac{x}{2}\right\rceil,\qquad
    T_S(x)=
    \begin{cases}
    U(x) & x\in S,\\
    D(x) & x\notin S.
    \end{cases}
    $$
    Here $T_S^n$ is the $n$-fold iterate and $T_S^0$ is the identity. The directed graph $G$ has vertex set $P$ and edges $x\to U(x)$ and $x\to D(x)$ at each vertex. A ray is an infinite directed path with distinct vertices.
