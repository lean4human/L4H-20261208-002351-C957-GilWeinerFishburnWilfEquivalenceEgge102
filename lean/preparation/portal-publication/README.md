# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gil–Weiner’s Fishburn Wilf-equivalence conjecture for 2413, 2431, and 3241 (Egge, Conjecture 10.2)

## Original statement

    Write a permutation of $[n]=\{1,\ldots,n\}$ in one-line notation as $\pi_1\cdots\pi_n$. It is a Fishburn permutation if there are no indices $1\le i<i+1<k\le n$ with $\pi_i=\pi_k+1<\pi_{i+1}$. It avoids a classical pattern $\sigma$ if no subsequence has the same relative order as $\sigma$. Write $F_n(\sigma)$ for the set of length-$n$ Fishburn permutations avoiding $\sigma$.
    
    For every integer $n\ge 0$, Gil and Weiner conjecture that
    
    $$|F_n(2413)|=|F_n(2431)|=|F_n(3241)|.$$

## Source or original work

    Juan B. Gil and Michael D. Weiner first state this conjecture in Section 3 of arXiv:1812.01682v1 (2018). Eric S. Egge attributes it to them in Conjecture 10.2 of arXiv:2208.01484v1 (2022) and reports verification through length 15.

## Definitions and assumptions

    The domain is all nonnegative integer lengths. At $n=0$, the empty permutation belongs to all three classes. Each class is defined by the Fishburn condition and its one specified classical pattern.
