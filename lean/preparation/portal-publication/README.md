# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are almost all isomorphism classes of convex geometries primitive?

## Original statement

    For each positive integer $n$, let $g_n$ be the number of isomorphism classes of convex geometries on an $n$-element ground set, and let $p_n$ count the classes whose geometries are primitive. Does the fraction of primitive classes tend to one?
    $$
    \lim_{n\to\infty}\frac{p_n}{g_n}=1\,?
    $$
    Equivalently, for every real $\varepsilon>0$, does there exist an integer $N\ge 1$ such that $\lvert p_n/g_n-1\rvert<\varepsilon$ for every integer $n\ge N$?

## Source or original work

    Domenico Cantone, Jean-Paul Doignon, Alfio Giarlotta, and Stephen Watson posed this question in Resolutions of Convex Geometries, in the fourth item of Section Six on printed page twenty-seven of the first arXiv version.

## Definitions and assumptions

    A convex geometry on a finite nonempty set $X$ is a family $\mathcal G$ of subsets of $X$ that contains the empty set, is closed under pairwise intersections, and satisfies the following extension axiom. For each $G\in\mathcal G$ with $G\ne X$, some $x\in X\setminus G$ satisfies $G\cup\{x\}\in\mathcal G$.
    
    An isomorphism from $(X,\mathcal G)$ to $(Y,\mathcal H)$ is a bijection $\sigma:X\to Y$ such that $A\in\mathcal G$ if and only if $\sigma[A]\in\mathcal H$ for every $A\subseteq X$.
    
    A geometry is primitive if it cannot be written as a resolution whose base has at least two elements and at least one of whose fibers has at least two elements. By the authors' shrinkability theorem, this is equivalent to the absence of a subset $S\subseteq X$ with $1<|S|<|X|$ satisfying both of the following conditions.
    
    - For every $G\in\mathcal G$, if $G\cap S\ne S$, then $G\setminus S\in\mathcal G$.
    - For every $G,H\in\mathcal G$, if $G\cap S\ne\varnothing$ and $G\setminus S\in\mathcal G$, then $(G\setminus S)\cup(H\cap S)\in\mathcal G$.
