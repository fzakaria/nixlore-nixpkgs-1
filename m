From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.picos: fix build
Date: Sun, 29 Dec 2024 09:06:30 +0000
Message-ID: <365343.c2564659908@nixpkgs.nixlore.dev>
In-Reply-To: <365343@nixpkgs.nixlore.dev>
References: <365343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365343#issuecomment-2564659908
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing test on `x86_64-darwin`, can you try disabling it ?
```
======================================================================
ERROR: Entanglement assisted rate-distortion (EARD): Solution [CVXOPT]
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.11-picos-2.5.1.drv-0/picos-2.5.1/tests/ptest_quantentr.py", line 326, in setUp
    P.add_constraint(X | np.eye(n * n) - purfifiedRho <= allowDistortion)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: '<=' not supported between instances of 'ComplexAffineExpression' and 'float'

----------------------------------------------------------------------
Ran 274 tests in 521.378s

FAILED (errors=1, skipped=47)
```
