From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.matplotlib: 3.9.0 -> 3.9.1
Date: Mon, 05 Aug 2024 11:37:59 +0000
Message-ID: <332432.c2268864516@nixpkgs.nixlore.dev>
In-Reply-To: <332432@nixpkgs.nixlore.dev>
References: <332432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332432#issuecomment-2268864516
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `sage-tests` fails:

```
sage-tests> ----------------------------------------------------------------------
sage-tests> sage -t --long --random-seed=59065449193823043700069897869983817452 /nix/store/g64qyrrhp5vigv3rna443dxbmw5j82cf-sage-src-10.3/src/sage/plot/plot.py  # 1 doctest failed
sage-tests> ----------------------------------------------------------------------
sage-tests> Total time for all tests: 1437.0 seconds
sage-tests>     cpu time: 17407.8 seconds
sage-tests>     cumulative wall time: 21175.3 seconds
sage-tests> Features detected for doctesting: conway_polynomials,cvxopt,database_ellcurves,database_graphs,fpylll,gap_package_atlasrep,gap_package_polycyclic,gfan,jmol,lrcalc_python,mpmath,nauty,networkx,numpy,palp,pexpect,pillow,polytopes_db,pplpy,primecountpy,ptyprocess,pyparsing,rubiks,sage.combinat,sage.geometry.polyhedron,sage.graphs,sage.groups,sage.libs.braiding,sage.libs.ecl,sage.libs.flint,sage.libs.gap,sage.libs.linbox,sage.libs.m4ri,sage.libs.ntl,sage.libs.pari,sage.libs.singular,sage.misc.cython,sage.modular,sage.modules,sage.numerical.mip,sage.plot,sage.rings.complex_double,sage.rings.finite_rings,sage.rings.function_field,sage.rings.number_field,sage.rings.padics,sage.rings.polynomial.pbori,sage.rings.real_double,sage.rings.real_mpfr,sage.schemes,sage.symbolic,scipy,singular,sphinx,sympy,threejs
sage-tests> pytest is not installed in the venv, skip checking tests that rely on it
```

Which is also peculiar, as it is unrelated to matplotlib... ccing also @timokau @omasanori @7c6f434c & @collares .
