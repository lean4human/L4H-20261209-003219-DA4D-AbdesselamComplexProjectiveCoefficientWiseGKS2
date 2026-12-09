# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abdesselam’s conjecture on the coefficient-wise Griffiths–Kelly–Sherman second inequality for the complex projective model

## Original statement

    For every integer $N\ge 2$ and every finite lattice volume, the $\mathbb{CP}^{N-1}$ model satisfies the coefficient-wise GKS 2 inequalities. More precisely, for every $m\ge 0$, every matrix $V\in\mathbb N^{m\times E}$ of interaction exponents, all $a,b\in\mathbb N^E$ and every $\gamma\in\mathbb N^m$, prove the inequality below, where $(\alpha V)_e=\sum_{i=1}^m\alpha_i V_{i,e}$ and $M$ is the free moment defined in the assumptions.
    
    $$
    \sum_{\substack{\alpha,\beta\in\mathbb N^m\\\alpha+\beta=\gamma}}
    \left(\prod_{i=1}^m\binom{\gamma_i}{\alpha_i}\right)
    \bigl[M(a+b+\alpha V)M(\beta V)-M(a+\alpha V)M(b+\beta V)\bigr]\ge 0.
    $$

## Source or original work

    Abdelmalek Abdesselam, Non-Abelian Correlation Inequalities and Stable Determinantal Polynomials, arXiv:2207.07603v2 (2022). §1, Conjecture 1.1, CP^(N−1) clause (p. 5), with equation (1) on p. 4 and the model on pp. 3 and 8.

## Definitions and assumptions

    Let $N\ge 2$ be an integer and let $\Lambda=\{1,\dots,p\}$ index the sites of a finite lattice volume. Write $E=\{(i,j):1\le i<j\le p\}$ and let $z=(z_i)_{i\in\Lambda}$ consist of independent complex unit vectors, each with the $U(N)$-invariant Borel probability law on the unit sphere of $\mathbb C^N$. For $e=(i,j)$ put $O_e(z)=|\langle z_i,z_j\rangle|^2$, where the inner product is Hermitian. These observables descend to the complex projective spins because they are invariant under independent unit phases. For $c\in\mathbb N^E$ set $M(c)=\mathbb E[\prod_{e\in E}O_e(z)^{c_e}]$ under this free law, with $\mathbb N=\{0,1,2,\dots\}$.
