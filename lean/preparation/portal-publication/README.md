# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang’s ideal trapezoid tiling conjecture with leg-length divisibility

## Original statement

    Zhang’s first version conjectured the following equivalence. For every tile with side lengths $a,b,c$ satisfying the assumptions below and every ideal trapezoid with short base $x$ and equal legs of length $\ell$, the trapezoid can be tiled by finitely many congruent copies of the tile if and only if
    $$
    x>c^2-a-b
    \qquad\text{and}\qquad
    \ell=k\,ab\quad\text{for some }k\in\mathbb Z.
    $$
    The second parameter $y$ in this version is the leg length $\ell$. The inequality is over real lengths. In the fourth version, Section 2.2 defines $y$ as the long base, so its Conjecture 5 applies divisibility to $x+\ell$. The two criteria can differ on the same trapezoid. For tile sides $(3,5,7)$ with $x=42$ and $\ell=15$, the threshold and leg conditions hold, while the long base is $57=3\cdot15+12$.
    
    The first version itself contains a counterexample to necessity. For $(a,b,c)=(3,5,7)$, Lemma 1 and Figure 2 on page 4 give short base $a^2+b^2=34$, leg length $ab=15$, and long base $34+15=49=c^2$. Figure 2 labels the upper short base $DC$ and the lower long base $AB$, reversing the base labels used in the opening definition in Section 2.2. The left leg $AD$ has length $15$. Placing $E$ on $DC$ with $DE=9$ and $EC=25$ cuts the trapezoid into $ADE$, $EBC$, and $AEB$, with length multisets $(9,15,21)$, $(15,25,35)$, and $(21,35,49)$. These triangles are scaled copies of the tile by factors $3$, $5$, and $7$. Dividing each side of a scaled copy into as many equal segments as its scale factor and drawing the parallel grid gives $9$, $25$, and $49$ congruent tiles, for a total of $83$. Here the leg is a multiple of $ab$, but $x=34$ is below $c^2-a-b=41$. The same construction also violates the threshold in the fourth version.

## Source or original work

    Yan X Zhang, Tiling Triangles with 120-Degree Angles, arXiv:2512.22696v1, first announced 29 December 2025 Eastern Time. Section 6, Conclusion and Future Work, Conjecture 5, printed and PDF page 15. The short-base and leg convention is in Section 2.2, printed and PDF pages 3–4.

## Definitions and assumptions

    The tile is a nondegenerate Euclidean triangle with positive, pairwise coprime integer side lengths $a,b,c$. Its angle opposite $c$ is $120^\circ$, expressed by the cosine law as $c^2=a^2+ab+b^2$.
    
    The ideal trapezoid is nondegenerate. Its two base angles on the long base are $60^\circ$ and those on the short base are $120^\circ$. Its lengths satisfy $x>0$ and $\ell>0$, with long base $x+\ell$. By a rigid motion allowing reflection, take the consecutive vertices to be
    $$
    (0,0),\quad (x+\ell,0),\quad
    \left(x+\frac{\ell}{2},\frac{\ell\sqrt{3}}{2}\right),\quad
    \left(\frac{\ell}{2},\frac{\ell\sqrt{3}}{2}\right).
    $$
    Its region is the closed convex hull of these vertices. Each tile has side-length multiset $\{a,b,c\}$, with reflections allowed. The tiles have pairwise disjoint interiors, and their closed regions have union equal to the entire trapezoid.
