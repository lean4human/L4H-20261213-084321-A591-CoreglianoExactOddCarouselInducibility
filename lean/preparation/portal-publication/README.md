# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Coregliano’s conjecture on the exact inducibility of odd carousel tournaments

## Original statement

    For each nonnegative integer $k$, let $R_{2k+1}$ be the tournament on $\mathbb{Z}/(2k+1)\mathbb{Z}$ with arcs $x\to x+j$ for $1\le j\le k$.
    
    Determine whether, for every $k\in\mathbb{N}$ including zero, the inducibility of $R_{2k+1}$ satisfies
    $$I(R_{2k+1})=4^{-k}.$$

## Source or original work

    Leonardo Nagami Coregliano, Quasi-Carousel Tournaments, arXiv preprint version two, 2015. Conjecture Five dot Four, page twenty-four.

## Definitions and assumptions

    A tournament has no loops and exactly one directed arc between every pair of distinct vertices. Let $H$ have $m$ vertices. For a tournament $T$ with $N\ge m$ vertices, the induced density $p(H;T)$ is the number of subsets of $m$ vertices inducing a tournament isomorphic to $H$, divided by $\binom{N}{m}$.
    
    For each $N\ge m$, take the maximum of $p(H;T)$ over all tournaments $T$ on $N$ vertices. These maxima are nonincreasing in $N$ by averaging over vertex subsets. The inducibility is
    $$I(H)=\lim_{N\to\infty}\max_{|V(T)|=N}p(H;T)
          =\inf_{N\ge m}\max_{|V(T)|=N}p(H;T).$$

## Source attribution

Authors: Leonardo Nagami Coregliano

Location: Conjecture Five dot Four, page twenty-four of Quasi-Carousel Tournaments, arXiv preprint version two.

Coregliano proposed that the carousel limit maximizes every odd carousel density. Witold Sikora and Piotr Kuc restated the conjecture in inducibility form and computed the predicted density of the circular construction. They cite the known exact values for the cyclic triangle and the five-vertex carousel.

Previous manuscript commit: `05b5ace4b2add4124cac278704aaf9be9b17f7ba`

## 中文题面

对每个非负整数 $k$，令 $R_{2k+1}$ 为顶点集为 $\mathbb{Z}/(2k+1)\mathbb{Z}$ 的锦标赛，其弧为 $x\to x+j$，其中 $1\le j\le k$。

判断是否对所有 $k\in\mathbb{N}$（含零），$R_{2k+1}$ 的诱导度均满足
$$I(R_{2k+1})=4^{-k}.$$
