From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Sat, 15 Mar 2025 13:25:30 +0000
Message-ID: <382309.c2726554168@nixpkgs.nixlore.dev>
In-Reply-To: <382309@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309#issuecomment-2726554168
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: builder for '/nix/store/xarfqljzrb3aqhl6wx37lbs6pkcc3qxy-python3.14-astor-0.8.1.drv' failed with exit code 1;
       last 25 log lines:
       >
       >     def test_nan(self):
       > >       self.assertTrue(math.isnan(astornum(float('nan'))))
       >
       > tests/test_code_gen.py:317:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > x = nan
       >
       >     def astornum(x):
       > >       return astorexpr(ast.Num(n=x))
       > E       AttributeError: module 'ast' has no attribute 'Num'
       >
       > tests/test_code_gen.py:31: AttributeError
       > =========================== short test summary info ============================
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_complex - AttributeError: module 'ast' has no attribute 'Num'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_deprecated_constant_nodes - AttributeError: module 'ast' has no attribute 'Num'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_deprecated_name_constants - AttributeError: module 'ast' has no attribute 'NameConstant'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_fstring_debugging - AttributeError: module 'ast' has no attribute 'Str'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_fstring_escaped_braces - AttributeError: module 'ast' has no attribute 'Str'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_fstring_trailing_newline - AttributeError: module 'ast' has no attribute 'Str'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_fstrings - AttributeError: module 'ast' has no attribute 'Str'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_inf - AttributeError: module 'ast' has no attribute 'Num'
       > FAILED tests/test_code_gen.py::CodegenTestCase::test_nan - AttributeError: module 'ast' has no attribute 'Num'
       > ============ 9 failed, 42 passed, 2 skipped, 2 deselected in 0.51s =============
       For full logs, run 'nix log /nix/store/xarfqljzrb3aqhl6wx37lbs6pkcc3qxy-python3.14-astor-0.8.1.drv'.
error: 1 dependencies of derivation '/nix/store/jcy8nadyy0rwakcg2jwy1afgm9c0qbkg-python3.14-trio-0.28.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y2avh8ds3fj1lh293p045gz1zy7f1mfi-python3.14-anyio-4.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p6fcn6xnfbjpqnnh28ccyrhcvinjih6s-python3.14-fastapi-0.115.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2y5hyl2rhf0dwriya379sf18pb8lvwgd-python3.14-pytest-trio-0.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/04i629vmqiac43xa3l14qs16ixs6iafm-python3.14-selenium-4.28.0.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-mercurial-6.9.1.drv-1/build/mercurial-6.9.1/tests"': Directory not empty
error (ignored): error: cannot unlink '"/tmp/nix-build-boost-1.87.0.drv-2/build/boost_1_87_0/boost/math"': Directory not empty
error: 1 dependencies of derivation '/nix/store/xfs9xs991v47f3zif2010cm85icgvvfq-python3.14-django-4.2.19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xwp0f8955c4ybibyxy6bygsv7i57kh96-python3.14-netbox-branching-0.5.3.drv' failed to build
