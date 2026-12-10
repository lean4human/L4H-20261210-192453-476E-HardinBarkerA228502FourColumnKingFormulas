# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin–Barker formulas for nonattacking kings on four-column strips (OEIS A228502)

## Original statement

    For each integer $n\ge 1$, let $a(n)$ count the $n\times 4$ binary arrays whose top-left entry is $1$ and in which no two entries equal to $1$ are adjacent horizontally, vertically or along either diagonal.
    
    Prove the two empirical formulas in OEIS A228502. For every integer $n\ge 5$,
    
    $$
    a(n)=2a(n-1)+7a(n-2)-2a(n-3)-3a(n-4).
    $$
    
    The ordinary generating series satisfies
    
    $$
    \sum_{n\ge 1}a(n)x^n=\frac{x(1-x)(3+2x)}{1-2x-7x^2+2x^3+3x^4}.
    $$

## Source or original work

    R. H. Hardin and Colin Barker, OEIS A228502, revision 12. The AUTHOR line credits Hardin on 23 August 2013. The empirical generating function is credited to Barker on 12 September 2018. https://oeis.org/A228502

## Definitions and assumptions

    Rows and columns are labelled and the board has open boundaries. The recurrence is an equality over $\mathbb{Z}$. Set $a(0)=0$ for the formal series, since the board of height zero has no occupied corner. The denominator has constant coefficient $1$, so it is invertible in $\mathbb{Z}[[x]]$.
