From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Sat, 24 Feb 2024 06:01:52 +0000
Message-ID: <291040.c1962269102@nixpkgs.nixlore.dev>
In-Reply-To: <291040@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#issuecomment-1962269102
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 291040` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gdtoolkit_4
- gdtoolkit_4.dist

  2 packages built:

- gdtoolkit_3
- gdtoolkit_3.dist

logs
```
=============================== warnings summary ===============================
gdtoolkit/parser/parser.py:8
  /build/source/gdtoolkit/parser/parser.py:8: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/generated/test_expression_parsing.py::test_expression_formatting - gdtoolkit.formatter.exceptions.TreeInvariantViolation: TreeInvariantViolati...
===== 1 failed, 497 passed, 307 skipped, 2 deselected, 1 warning in 44.31s =====

```
