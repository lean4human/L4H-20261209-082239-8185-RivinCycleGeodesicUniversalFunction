# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rivin’s Open Problem 3 on the universal function of the cycle geodesic

## Original statement

    Rivin asks for a closed form of the limiting logarithmic rate of the permanent along the geodesic from the identity to the $n$-cycle permutation matrix. For real $0<t<1$ let $\delta(t)=\min(t,1-t)$. Is the universal function on the interior given by
    
    $$f(t)=1-\pi\delta(t)\cot\bigl(\pi\delta(t)\bigr)?$$
    
    Precisely, does $r_n(t)\to f(t)$ as $n\to\infty$ for every fixed real $0<t<1$ with $t\ne\tfrac12$, and does $r_{2m+1}(\tfrac12)\to 1$ as $m\to\infty$?
    
    At $t=\tfrac12$ the permanent vanishes in positive even dimensions, so the real logarithmic rate at the midpoint is taken along odd dimensions. The endpoint values $f(0)=f(1)=0$ describe the continuous extension of the interior formula.

## Source or original work

    Igor Rivin, Permanents of matrix ensembles: computation, distribution, and geometry, arXiv:2602.10141v3 (2026). §8.4, Open Problem 3, p. 19. The same question is stated in §8.2, p. 18. The matrix and rate are in §4.1, Eq. (2) and Observation 4, p. 7. Observation 5, pp. 7–8, distinguishes odd and even dimensions at the midpoint.

## Definitions and assumptions

    For a positive integer $n$, use the complex matrix from Eq. (2), whose row and column indices $j,\ell$ run from $0$ to $n-1$. For $0<t<1$ set
    
    $$
    \bigl(\gamma_n(t)\bigr)_{j\ell}
      =\frac{e^{2\pi i t}-1}{n\bigl(e^{2\pi i(\ell-j+t)/n}-1\bigr)},
    \qquad
    r_n(t)=-\frac1n\log\bigl|\operatorname{perm}(\gamma_n(t))\bigr|.
    $$
    
    Here $i^2=-1$, $\operatorname{perm}$ is the matrix permanent, and $\log$ is the natural real logarithm of its complex modulus, taken where the permanent is nonzero.
