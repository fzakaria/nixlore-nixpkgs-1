From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.picos: fix build
Date: Sat, 21 Dec 2024 14:31:21 +0000
Message-ID: <365343.c2558137960@nixpkgs.nixlore.dev>
In-Reply-To: <365343@nixpkgs.nixlore.dev>
References: <365343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365343#issuecomment-2558137960
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/rxifg8x8zcrxrgzavhslnbq2i4iy15w3-python3.11-picos-2.5.1.drv' failed with exit code 2;
       last 25 log lines:
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-python3.11-picos-2.5.1.drv-0/ in /nix/store/pnzssavp1d7ga471hc4vrjxl5c13jn9n-python3.11-picos-2.5.1...
       > patching script interpreter paths in /nix/store/pnzssavp1d7ga471hc4vrjxl5c13jn9n-python3.11-picos-2.5.1
       > stripping (with command strip and flags -S) in  /nix/store/pnzssavp1d7ga471hc4vrjxl5c13jn9n-python3.11-picos-2.5.1/lib
       > checking for references to /private/tmp/nix-build-python3.11-picos-2.5.1.drv-0/ in /nix/store/k1nq2n3csiyx9m705l68kzdilzx01k33-python3.11-picos-2.5.1-dist...
       > patching script interpreter paths in /nix/store/k1nq2n3csiyx9m705l68kzdilzx01k33-python3.11-picos-2.5.1-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > ======================================================================
       > ERROR: Entanglement assisted rate-distortion (EARD): Solution [CVXOPT]
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-python3.11-picos-2.5.1.drv-0/picos-2.5.1/tests/ptest_quantentr.py", line 326, in setUp
       >     P.add_constraint(X | np.eye(n * n) - purfifiedRho <= allowDistortion)
       >                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > TypeError: '<=' not supported between instances of 'ComplexAffineExpression' and 'float'
       >
       > ----------------------------------------------------------------------
       > Ran 274 tests in 200.377s
       >
       > FAILED (errors=1, skipped=47)
       For full logs, run 'nix log /nix/store/rxifg8x8zcrxrgzavhslnbq2i4iy15w3-python3.11-picos-2.5.1.drv'.
error: builder for '/nix/store/01ym3f7f929yw3l5fqzsm4vd9qs8r9dz-python3.12-picos-2.5.1.drv' failed with exit code 2;
       last 25 log lines:
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-python3.12-picos-2.5.1.drv-0/ in /nix/store/f2d8b5915jcqdg9gs7adkaj2m88bwb34-python3.12-picos-2.5.1...
       > patching script interpreter paths in /nix/store/f2d8b5915jcqdg9gs7adkaj2m88bwb34-python3.12-picos-2.5.1
       > stripping (with command strip and flags -S) in  /nix/store/f2d8b5915jcqdg9gs7adkaj2m88bwb34-python3.12-picos-2.5.1/lib
       > checking for references to /private/tmp/nix-build-python3.12-picos-2.5.1.drv-0/ in /nix/store/8ck5prh1d0yfngwr5jjy1wpl08r64aw8-python3.12-picos-2.5.1-dist...
       > patching script interpreter paths in /nix/store/8ck5prh1d0yfngwr5jjy1wpl08r64aw8-python3.12-picos-2.5.1-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > ======================================================================
       > ERROR: Entanglement assisted rate-distortion (EARD): Solution [CVXOPT]
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-python3.12-picos-2.5.1.drv-0/picos-2.5.1/tests/ptest_quantentr.py", line 326, in setUp
       >     P.add_constraint(X | np.eye(n * n) - purfifiedRho <= allowDistortion)
       >                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > TypeError: '<=' not supported between instances of 'ComplexAffineExpression' and 'float'
       >
       > ----------------------------------------------------------------------
       > Ran 274 tests in 202.129s
       >
       > FAILED (errors=1, skipped=47)
       For full logs, run 'nix log /nix/store/01ym3f7f929yw3l5fqzsm4vd9qs8r9dz-python3.12-picos-2.5.1.drv'.
error: 2 dependencies of derivation '/nix/store/4ybmp27xvxgpmw55xyzm7lpydbba2hj2-review-shell.drv' failed to build
```
