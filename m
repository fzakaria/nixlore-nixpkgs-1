From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.SemiCompRisks: fixed build
Date: Fri, 01 Mar 2024 22:55:09 +0000
Message-ID: <289825.r1912207924@nixpkgs.nixlore.dev>
In-Reply-To: <289825@nixpkgs.nixlore.dev>
References: <289825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289825#pullrequestreview-1912207924
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Running a vignette example:
```r
> summary(fit_WB)

Analysis of independent semi-competing risks data 
semi-Markov assumption for h3

#####

DIC:  18323
LPML:  -9297 
Credibility level: 0.05

#####

Hazard ratios:
   exp(beta1)    LL    UL exp(beta2)    LL    UL exp(beta3)    LL    UL
x1      1.269 1.182 1.343      1.526 1.404 1.688      1.816 1.688 2.052
x2      1.922 1.708 2.125      2.160 1.970 2.364      2.196 2.019 2.476
x3      0.912 0.853 0.973         NA    NA    NA         NA    NA    NA

Variance of frailties:
 theta    LL    UL
 0.925 0.814 1.072

Baseline hazard function components:
                    h1-PM     LL     UL  h2-PM     LL     UL  h3-PM     LL
Weibull: log-kappa -1.125 -1.203 -1.030 -2.831 -2.982 -2.692 -2.831 -3.094
Weibull: log-alpha -0.488 -0.537 -0.449 -0.265 -0.350 -0.219 -0.488 -0.542
                       UL
Weibull: log-kappa -2.671
Weibull: log-alpha -0.375

```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
