# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chiribella–Aurell–Życzkowski conjecture on time reversal of quantum channels

## Original statement

    For every integer $d\ge 2$, show that no symmetry of the full set of quantum channels on $M_d(\mathbb{C})$ satisfies $S(\operatorname{Ad}_U)=\operatorname{Ad}_{U^\dagger}$ for every unitary matrix $U$, and that no such symmetry satisfies $S(\operatorname{Ad}_U)=\operatorname{Ad}_{U^{\mathsf T}}$ for every unitary $U$. Here $\operatorname{Ad}_U(X)=UXU^\dagger$, and $U^{\mathsf T}$ is the matrix transpose in a fixed basis.

## Source or original work

    Giulio Chiribella, Erik Aurell and Karol Życzkowski. Symmetries of quantum evolutions. Phys. Rev. Research 3, 033028 (2021). DOI 10.1103/PhysRevResearch.3.033028. arXiv:2101.04962v5.

## Definitions and assumptions

    A channel is a completely positive, trace-preserving complex-linear endomorphism of $M_d(\mathbb{C})$. A symmetry is a bijection of this channel set onto itself satisfying $S(p\Phi+(1-p)\Psi)=pS(\Phi)+(1-p)S(\Psi)$ for every pair of channels $\Phi,\Psi$ and every real $p\in[0,1]$. The conjecture drops the composition-order reversal assumption from the channel result cited as Ref. [56] in the source.
