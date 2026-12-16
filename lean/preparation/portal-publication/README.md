# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Goldfeld’s Conjecture on Analytic Rank Density

## Original statement

    Prove that for each $j\in\{0,1\}$ the following limit holds.
    
    $$\lim_{X\to\infty}\frac{\#\{d\in D_X:r_{\mathrm{an}}(E^{(d)})=j\}}{\#D_X}=\frac12.$$

## Source or original work

    OpenAI, Goldfeld’s analytic density conjecture and the 2-converse for elliptic curves, 7 October 2026. Theorem 1.2, p. 2, and Section 14, pp. 123–124.

## Definitions and assumptions

    Fix an elliptic curve $E/\mathbb Q$ with a short Weierstrass equation $y^2=x^3+ax+b$, where $a,b\in\mathbb Q$ and $4a^3+27b^2\ne0$. For a nonzero integer $d$, write $E^{(d)}$ for the quadratic twist with equation $y^2=x^3+d^2ax+d^3b$.
    
    Count both signs of the squarefree integer $d$, and put $D_X=\{d\in\mathbb Z:0<|d|\le X,\ d\text{ squarefree}\}$.
    
    Let $r_{\mathrm{an}}(E^{(d)})$ be the order of vanishing at $s=1$ of the entire continuation of the Hasse–Weil L-series of $E^{(d)}$ from $\operatorname{Re}(s)>3/2$.
