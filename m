From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.afdko (with utf8cpp 4.0.4+)
Date: Wed, 03 Jan 2024 19:32:58 +0000
Message-ID: <278546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278546
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#276579 was reverted since it breaks `python311Packages.afdko`, with

```
error: builder for '/nix/store/af6l5pc3zm9zdiamr0q5f9fkr86ql015-python3.11-afdko-4.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > ../../nix/store/6dsx7y855a79l3ynz9vpk0y2fddyl5pj-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/pkg_resources/__init__.py:2350
       >   /nix/store/6dsx7y855a79l3ynz9vpk0y2fddyl5pj-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/pkg_resources/__init__.py:2350: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs')`.
       >   Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
       >     declare_namespace(parent)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/tx_test.py::test_alt_missing_glyph - AssertionError: assert False
       > = 1 failed, 1448 passed, 6 skipped, 90 deselected, 8 xfailed, 4 warnings in 70.83s (0:01:10) =
       > /nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 1553: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/af6l5pc3zm9zdiamr0q5f9fkr86ql015-python3.11-afdko-4.0.0.drv'.
```

_Originally posted by @spiage in https://github.com/NixOS/nixpkgs/issues/276579#issuecomment-1875862095_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278546
