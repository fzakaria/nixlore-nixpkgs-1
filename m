From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pwlf: 2.4.0 -> 2.5.1
Date: Sun, 23 Feb 2025 21:03:51 +0000
Message-ID: <384594.c2677115126@nixpkgs.nixlore.dev>
In-Reply-To: <384594@nixpkgs.nixlore.dev>
References: <384594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384594#issuecomment-2677115126
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>   variance = np.dot(e, e) / (ny - nb)
       > /private/tmp/nix-build-python3.12-pwlf-2.5.0.drv-0/source/pwlf/pwlf.py:1471: RuntimeWarning: invalid value encountered in multiply
       >   pre_var = variance * np.dot(
       > .................
       > ======================================================================
       > ERROR: test_float128 (tests.tests.TestEverything.test_float128)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-python3.12-pwlf-2.5.0.drv-0/source/tests/tests.py", line 583, in test_float128
       >     np.linspace(0, 10, 3, dtype=np.float128),
       >                                 ^^^^^^^^^^^
       >   File "/nix/store/1qdjbsbqq9vlbn9g0amydwi4ldmwkn9m-python3.12-numpy-2.2.2/lib/python3.12/site-packages/numpy/__init__.py", line 414, in __getattr__
       >     raise AttributeError("module {!r} has no attribute "
       > AttributeError: module 'numpy' has no attribute 'float128'. Did you mean: 'float16'?
       >
       > ----------------------------------------------------------------------
       > Ran 62 tests in 12.332s
       >
       > FAILED (errors=1)
       For full logs, run 'nix log /nix/store/lpsk8my7sa2crl0zaz16d3f9p200cnh5-python3.12-pwlf-2.5.0.drv'.
error: builder for '/nix/store/n8r8z43xn27gzzsyyhs71b7i8xsdk7rk-python3.13-pwlf-2.5.0.drv' failed with exit code 1;
       last 25 log lines:
       >                        ...
       >                        [ 2.286e-01  7.723e-01]
       >                        [ 2.288e-01  7.703e-01]]
       >  population_energies: [ 8.873e-01  8.894e-01 ...  8.884e-01  8.884e-01]
       > ....../private/tmp/nix-build-python3.13-pwlf-2.5.0.drv-0/source/pwlf/pwlf.py:1461: RuntimeWarning: divide by zero encountered in scalar divide
       >   variance = np.dot(e, e) / (ny - nb)
       > /private/tmp/nix-build-python3.13-pwlf-2.5.0.drv-0/source/pwlf/pwlf.py:1471: RuntimeWarning: invalid value encountered in multiply
       >   pre_var = variance * np.dot(
       > .................
       > ======================================================================
       > ERROR: test_float128 (tests.tests.TestEverything.test_float128)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-python3.13-pwlf-2.5.0.drv-0/source/tests/tests.py", line 583, in test_float128
       >     np.linspace(0, 10, 3, dtype=np.float128),
       >                                 ^^^^^^^^^^^
       >   File "/nix/store/km2m3g1ld3ifc3rzmsb2sbimn7qgwq8h-python3.13-numpy-2.2.2/lib/python3.13/site-packages/numpy/__init__.py", line 414, in __getattr__
       >     raise AttributeError("module {!r} has no attribute "
       >                          "{!r}".format(__name__, attr))
       > AttributeError: module 'numpy' has no attribute 'float128'. Did you mean: 'float16'?
       >
       > ----------------------------------------------------------------------
       > Ran 62 tests in 12.737s
       >
       > FAILED (errors=1)
```
