# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chouikha’s cyclicity indicator for strictly convex polygons (§5)

## Original statement

    Let $\Pi_n$ be a strictly convex planar $n$-gon, where $n\ge 3$. Write $a_1,\ldots,a_n$ for its side lengths, $L_n=\sum_{i=1}^n a_i$ for its perimeter, and $A_n$ for its area. Define the pseudo-area $P_n$, the quotient $\phi_n$, and the regular reference $\phi_n^0$ by
    $$
    P_n=\frac{L_n^2}{4}\sqrt{\prod_{i=1}^n\left(1-\frac{2a_i}{L_n}\right)},\qquad
    \phi_n=\frac{A_n}{P_n},\qquad
    \phi_n^0=\frac{1}{n\tan(\pi/n)(1-2/n)^{n/2}}.
    $$
    
    Does every such polygon whose vertices do not all lie on one circle satisfy $\phi_n\le\phi_n^0$?

## Source or original work

    Abd Raouf Chouikha, On a conjecture about cyclic polygons, arXiv:2611.36157v1 (26 November 2026), DOI 10.48550/arXiv.2611.36157. §5, remark 2, printed and PDF p. 16, the display after “does the converse of Theorem 2.1 hold ?”. The polygon and cyclicity terminology is in §1, pp. 1–2. The formulas are equations (1) and (2), p. 2.

## Definitions and assumptions

    The vertices are distinct and indexed in boundary order, with the last joined to the first. All nonincident vertices lie strictly on the same side of each directed edge, consistently on the left or consistently on the right. Cyclicity means that a single Euclidean circle contains all vertices. The exponent $n/2$ in the regular reference is real.
