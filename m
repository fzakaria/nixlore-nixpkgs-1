From: "david-r-cox" <david-r-cox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soplex: 712 -> 713
Date: Tue, 11 Feb 2025 19:59:13 +0000
Message-ID: <378446.c2651939351@nixpkgs.nixlore.dev>
In-Reply-To: <378446@nixpkgs.nixlore.dev>
References: <378446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378446#issuecomment-2651939351
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs auto-update/soplex took 1m23s ➜ ./result/bin/soplex ~/Downloads/10teams.mps
SoPlex version 7.1.3 [mode: optimized] [precision: 8 byte] [rational: long double] [PaPILO: not available] [githash: NoGitInfo]
Copyright (c) 1996-2025 Zuse Institute Berlin (ZIB)

Reading (real) LP file </home/david/Downloads/10teams.mps> . . .
Reading took 0.00 seconds.

LP has 230 rows 2025 columns and 12150 nonzeros.

Equilibrium scaling LP (persistent)
Simplifier removed 20 rows, 425 columns, 2550 nonzeros, 0 col bounds, 25 row bounds
Reduced LP has 210 rows 1600 columns 9600 nonzeros
Equilibrium scaling LP
type |   time |   iters | facts |    shift | viol sum | viol num | obj value
  L  |    0.0 |       0 |     3 | 0.00e+00 | 1.20e+02 |      120 | 2.00000000e+01
  L  |    0.0 |     199 |     4 | 0.00e+00 | 2.50e+02 |      119 | 7.82750000e+02
  L  |    0.0 |     399 |     5 | 0.00e+00 | 4.19e+02 |      111 | 8.11000000e+02
  L  |    0.0 |     599 |     6 | 0.00e+00 | 2.12e+02 |      122 | 8.36000000e+02
  L  |    0.0 |     799 |     7 | 9.63e-03 | 4.71e+02 |      114 | 8.48999246e+02
  L  |    0.0 |     999 |     9 | 9.63e-03 | 2.48e+02 |      145 | 8.65999331e+02
  L  |    0.1 |    1199 |    12 | 2.20e-02 | 3.37e+02 |      137 | 8.66996998e+02
  L  |    0.1 |    1399 |    14 | 2.21e-02 | 2.56e+02 |      126 | 8.67997482e+02
  L  |    0.1 |    1599 |    15 | 2.21e-02 | 3.47e+02 |      121 | 8.67997724e+02
  L  |    0.1 |    1799 |    16 | 2.21e-02 | 5.41e+02 |      105 | 8.67998251e+02
  L  |    0.1 |    1999 |    17 | 2.21e-02 | 1.84e+02 |      100 | 8.74998342e+02
  L  |    0.1 |    2199 |    18 | 7.95e-03 | 1.10e+02 |      106 | 8.74998692e+02
  L  |    0.1 |    2399 |    19 | 7.97e-03 | 1.02e+02 |      115 | 8.78998537e+02
  L  |    0.1 |    2599 |    22 | 7.99e-03 | 1.86e+02 |      125 | 8.80998673e+02
  L  |    0.1 |    2799 |    23 | 8.01e-03 | 1.79e+02 |      112 | 8.96998338e+02
  L  |    0.1 |    2999 |    24 | 8.04e-03 | 1.07e+02 |      107 | 8.96998508e+02
  L  |    0.1 |    3199 |    27 | 5.78e-03 | 1.66e+02 |      109 | 8.99998425e+02
  L  |    0.1 |    3399 |    28 | 5.80e-03 | 6.32e+01 |       79 | 8.99998532e+02
  L  |    0.1 |    3599 |    30 | 5.83e-03 | 5.90e+01 |       82 | 8.99998654e+02
  L  |    0.1 |    3799 |    31 | 5.85e-03 | 8.77e+01 |       89 | 9.02998639e+02
  L  |    0.1 |    3999 |    33 | 5.87e-03 | 6.42e+01 |       74 | 9.10998690e+02
  L  |    0.2 |    4199 |    35 | 4.01e-03 | 4.20e+01 |       60 | 9.12998662e+02
  L  |    0.2 |    4399 |    37 | 4.05e-03 | 7.27e+01 |       91 | 9.12998782e+02
  L  |    0.2 |    4599 |    38 | 4.08e-03 | 5.67e+01 |       72 | 9.14998818e+02
  L  |    0.2 |    4799 |    40 | 4.10e-03 | 3.16e+01 |       80 | 9.14998874e+02
  L  |    0.2 |    4999 |    42 | 4.13e-03 | 1.64e+02 |       45 | 9.16999140e+02
  L  |    0.2 |    5199 |    46 | 3.35e-03 | 1.81e+01 |       41 | 9.16999171e+02
  L  |    0.2 |    5399 |    48 | 3.38e-03 | 1.35e+02 |       57 | 9.16999223e+02
  L  |    0.2 |    5599 |    51 | 3.40e-03 | 1.86e+01 |       59 | 9.16999253e+02
  L  |    0.2 |    5799 |    54 | 3.43e-03 | 3.74e+01 |       38 | 9.16999322e+02
type |   time |   iters | facts |    shift | viol sum | viol num | obj value
  L  |    0.2 |    5999 |    59 | 3.46e-03 | 5.32e+00 |       22 | 9.16999348e+02
  L  |    0.2 |    6199 |    66 | 2.53e-03 | 2.16e+00 |       20 | 9.16999354e+02
  L  |    0.3 |    6399 |    70 | 2.57e-03 | 2.91e+00 |       26 | 9.16999397e+02
  E  |    0.3 |    6569 |    76 | 0.00e+00 | 0.00e+00 |        0 | 9.17000000e+02
  E  |    0.3 |    6569 |    76 | 0.00e+00 | 0.00e+00 |        0 | 9.17000000e+02
 --- unscaling internal solution
 --- unsimplifying solution and basis
 --- unscaling external solution
 --- verifying computed solution
  L  |    0.0 |       0 |     2 | 0.00e+00 | 0.00e+00 |        0 | 9.17000000e+02
  L  |    0.0 |       0 |     2 | 0.00e+00 | 0.00e+00 |        0 | 9.17000000e+02
 --- unscaling external solution
 --- verifying computed solution

SoPlex status       : problem is solved [optimal]
Solving time (sec)  : 0.27
Iterations          : 6569
Objective value     : 9.17000000e+02
```
lgtm
