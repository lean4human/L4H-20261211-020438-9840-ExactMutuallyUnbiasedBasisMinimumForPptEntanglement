# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The exact minimum number of mutually unbiased bases for PPT entanglement detection

## Original statement

    For each positive local dimension $d$, determine the least positive integer $m$ for which there exist an indexed family $\mathcal{M}_m$ of $m$ pairwise mutually unbiased orthonormal bases of $\mathbb C^d$, a shift $s$ modulo $d$, and a positive-partial-transpose density matrix $\rho$ on $\mathbb C^d\otimes\mathbb C^d$ such that
    $$
    \operatorname{Re}\operatorname{Tr}\bigl(W^\Gamma(\mathcal{M}_m,s)\rho\bigr)<0.
    $$
    Determine the answer uniformly in $d$, reporting when no such family, shift and state exist. A finite answer requires attainability at that cardinality and exclusion of detection for every smaller cardinality, over all allowed families, shifts and states. The Lean target expresses exact determination as a total computation and uses the output $0$ for dimensions with no detection.

## Source or original work

    Bae, Bera, Chruściński, Hiesmayr and McNulty, How many mutually unbiased bases are needed to detect bound entangled states? The last paragraph of Section IX on page eight of arXiv version two poses the general minimum question. Section II on page three defines the shifted witness.

## Definitions and assumptions

    Index the bases by $\alpha=0,\ldots,m-1$ and their vectors by $i=0,\ldots,d-1$. The basis $\mathcal{B}_0=(e_0,\ldots,e_{d-1})$ is the canonical basis. Write $u_{\alpha i}$ for the $i$th vector of basis $\mathcal{B}_\alpha$. The vectors within each basis are orthonormal, and $|\langle u_{\alpha i},u_{\beta j}\rangle|^2=1/d$ whenever $\alpha\ne\beta$, for all $i,j$.
    
    Let $P_{\alpha i}=u_{\alpha i}u_{\alpha i}^\dagger$ and $E_l=e_le_l^\dagger$. Use the partial transpose of the witness in Equation (4) of the paper.
    $$
    W^\Gamma(\mathcal{M}_m,s)
      =\frac{d+m-1}{d}I_{d^2}
       -\sum_{l=0}^{d-1} E_l\otimes E_{l+s}
       -\sum_{\alpha=1}^{m-1}\sum_{i=0}^{d-1}
          P_{\alpha i}\otimes\overline{P_{\alpha i}}.
    $$
    The bar denotes entrywise complex conjugation in the canonical basis. In the shifted term $l+s$ is taken modulo $d$, and $s$ ranges over all residue classes. The state satisfies $\rho\succeq0$, $\operatorname{Tr}(\rho)=1$, and $\rho^\Gamma\succeq0$. Partial transposition exchanges the second indices in matrix entries, so $(\rho^\Gamma)_{(i,j),(k,l)}=\rho_{(i,l),(k,j)}$. The separable-state bound in Section II gives the entanglement interpretation of the strict trace inequality.
