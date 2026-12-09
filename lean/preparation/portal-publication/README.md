# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pretty good state transfer in double blow-ups of paths (Bhattacharjya–Monterde–Pal, Conjecture 1)

## Original statement

    Let $t\ge 2$ be an integer and $r$ an odd prime, and set $n=2^t r-1$. Is it true that, for every such $t,r$ and every vertex $u$ of $P_n$ with $2^{t-1}\mid u$, the double blow-up of $P_n$ has no pretty good state transfer between $(0,u)$ and $(1,u)$?

## Source or original work

    arXiv:2308.13887v2, §8 “Paths”, Conjecture 1, p. 8. The first question in the path paragraph of §12, p. 13, restates it.

## Definitions and assumptions

    The path $P_n$ has vertices $1,\ldots,n$ with edges between consecutive labels. Its double blow-up has vertices $(a,u)$ with $a\in\{0,1\}$ and $1\le u\le n$. Vertices $(a,u)$ and $(b,v)$ are adjacent exactly when $u$ and $v$ are adjacent in $P_n$.
    
    With $A$ the adjacency matrix of the double blow-up, set $U(s)=\exp(isA)$ for $s\in\mathbb{R}$. Pretty good state transfer between $x$ and $y$ means that there is a sequence $(s_k)_{k\ge 0}$ of real times such that
    $$
    \lim_{k\to\infty}\left|U(s_k)_{x,y}\right|=1.
    $$
