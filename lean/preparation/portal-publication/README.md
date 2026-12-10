# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Li–Tan circulant positivity conjecture for correlation matrices

## Original statement

    For every positive integer $n$ and every $n\times n$ complex Hermitian positive semidefinite matrix $H$ with $h_{ii}=1$ for all $i$, is the associated circulant matrix $C_H$ defined below positive semidefinite?

## Source or original work

    Mao-Sheng Li and Yi-Xi Tan, On the Bargmann invariants for quantum imaginarity, arXiv:2412.08022v1 (2024). §III, p. 5, right column, the definition of the associated circulant matrix and the paragraph beginning “For the case when n = 3”. §II, p. 2, Lemma 1 and the definition of H_n, plus equation (1) and the displayed cyclic shift C_n.

## Definitions and assumptions

    Index the rows and columns by $1,\dots,n$, with $\ell\oplus k$ denoting the representative of $\ell+k$ modulo $n$ in that index set. Let $C_n$ be the cyclic shift with $(C_n)_{ij}=1$ when $j=i\oplus 1$ and $0$ otherwise. For each nonzero $h_{ij}$, let $\theta_{ij}=\operatorname{Arg}(h_{ij})\in(-\pi,\pi]$ be its principal argument. Use $\theta_{ij}=0$ when $h_{ij}=0$. Define the coefficients and the circulant transform by
    
    $$
    z_k=\left(\prod_{\ell=1}^{n}|h_{\ell,\ell\oplus k}|\right)^{1/n}
    \exp\!\left(\frac{\mathrm{i}}{n}\sum_{\ell=1}^{n}\theta_{\ell,\ell\oplus k}\right),
    \qquad 0\le k<n.
    $$
    
    $$
    C_H=\sum_{k=0}^{n-1}z_k C_n^k.
    $$
