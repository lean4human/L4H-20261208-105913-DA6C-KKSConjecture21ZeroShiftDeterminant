# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 21 on the zero-shift determinant

## Original statement

    Let $n$ be a positive integer and let $D_n$ be the real determinant below.
    
    $$
    D_n=\det_{0\le i,j\le n-1}\left(
    2^i\binom{i+4j+3}{4j+3}+\binom{-i+4j+3}{4j+3}
    \right).
    $$
    
    Write $B_n$ for the following product of rising factorials.
    
    $$
    \begin{aligned}
    B_n={}&
    \prod_{i=1}^{\lfloor(n+3)/4\rfloor}(\tfrac15)_{n+3-4i}
    \prod_{i=1}^{\lfloor(n+2)/4\rfloor}(\tfrac25)_{n+2-4i}\\
    &{}\times
    \prod_{i=1}^{\lfloor(n+1)/4\rfloor}(\tfrac35)_{n+1-4i}
    \prod_{i=1}^{\lfloor n/4\rfloor}(\tfrac45)_{n-4i}.
    \end{aligned}
    $$
    
    Show that the identity below holds for every $n\ge 1$, where $m$ is a positive integer in each residue case.
    
    $$
    \begin{aligned}
    D_n&=\frac{2^{n^2-n+1}3^{2n}5^{-\frac58 n^2+\frac54 n}(2n)!(\tfrac23)_n}{B_n}
    \left(\prod_{i=1}^{n}\frac{(6i-4)!}{(5i)!}\right)\rho_n,\\[4pt]
    \rho_n&=
    \begin{cases}
    5^{3/8}, & n=4m-3,\\
    1, & n=4m-2,\\
    5^{-1/8}, & n=4m-1,\\
    1, & n=4m.
    \end{cases}
    \end{aligned}
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv:2401.08481v1 (16 January 2024). arXiv:2401.08481v1, §10, Conjecture 21, equation (10.1), printed/PDF p. 32. Equivalent form in Conjecture 23, equation (10.8), printed/PDF p. 33. The generalized binomial convention and rising factorial are on pp. 1–2. Later proof by Chen, Chern and Yoshida, arXiv:2507.15665v2, Theorem 5.1, equation (5.2).

## Definitions and assumptions

    For real $x$ and an integer $p\ge 0$, use $\binom{x}{p}=\frac{\prod_{k=0}^{p-1}(x-k)}{p!}$ and $(x)_p=\prod_{k=0}^{p-1}(x+k)$. Empty products equal $1$. The binomial coefficient is $0$ for $p<0$, as in (1.2). For real $t$, interpret fractional powers by $5^t=\exp(t\log 5)$.
