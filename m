From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soplex: 713 -> 716
Date: Thu, 19 Feb 2026 20:12:19 +0000
Message-ID: <399129.r3828271874@nixpkgs.nixlore.dev>
In-Reply-To: <399129@nixpkgs.nixlore.dev>
References: <399129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399129#pullrequestreview-3828271874
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be working
```
$ ./result/bin/soplex example.lp 
SoPlex version 7.1.6 [mode: optimized] [precision: 8 byte] [rational: long double] [PaPILO: not available] [githash: NoGitInfo]
Copyright (c) 1996-2025 Zuse Institute Berlin (ZIB)

Reading (real) LP file <example.lp> . . .
Reading took 0.00 seconds.

LP has 3 rows 4 columns and 12 nonzeros.

Equilibrium scaling LP (persistent)
Simplifier removed 0 rows, 0 columns, 0 nonzeros, 0 col bounds, 0 row bounds
Reduced LP has 3 rows 4 columns 12 nonzeros
Equilibrium scaling LP
type |   time |   iters | facts |    shift | viol sum | viol num | obj value 
  L  |    0.0 |       0 |     3 | 0.00e+00 | 2.29e+01 |        3 | 2.10000000e+02
  L  |    0.0 |       4 |     4 | 0.00e+00 | 0.00e+00 |        0 | 3.20000000e+01
 --- unscaling internal solution
 --- unsimplifying solution and basis
 --- unscaling external solution
 --- verifying computed solution
  L  |    0.0 |       0 |     1 | 0.00e+00 | 0.00e+00 |        0 | 3.20000000e+01
  L  |    0.0 |       0 |     1 | 0.00e+00 | 0.00e+00 |        0 | 3.20000000e+01
 --- unscaling external solution
 --- verifying computed solution

SoPlex status       : problem is solved [optimal]
Solving time (sec)  : 0.00
Iterations          : 4
Objective value     : 3.20000000e+01
```

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
