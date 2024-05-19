From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.symbolic: 3.1.1 -> 3.2.1
Date: Sun, 19 May 2024 15:46:57 +0000
Message-ID: <312818.r2065104799@nixpkgs.nixlore.dev>
In-Reply-To: <312818@nixpkgs.nixlore.dev>
References: <312818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312818#pullrequestreview-2065104799
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All tests pass.

There is a deprecation warning coming from sympy, because symbolic is using non-Expr objects in a Matrix.

```
/nix/store/8mw2kd3bi1fzvd7l3d8d7fs777ir3j4j-python3-3.11.9-env/lib/python3.11/site-packages/sympy/matrices/common.py:1989: SymPyDeprecationWarning:

non-Expr objects in a Matrix is deprecated. Matrix represents
a mathematical matrix. To represent a container of non-numeric
entities, Use a list of lists, TableForm, NumPy array, or some
other data structure instead.

See https://docs.sympy.org/latest/explanation/active-deprecations.html#deprecated-non-expr-in-matrix
for details.

This has been deprecated since SymPy version 1.9. It
will be removed in a future version of SymPy.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
