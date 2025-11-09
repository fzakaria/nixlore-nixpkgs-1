From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 09 Nov 2025 18:28:22 +0000
Message-ID: <423945.c3508661120@nixpkgs.nixlore.dev>
In-Reply-To: <423945@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#issuecomment-3508661120
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423945`
Commit: [`6a0154a5460dd33ec357c40d5d278ee248effb6a`](https://github.com/NixOS/nixpkgs/commit/6a0154a5460dd33ec357c40d5d278ee248effb6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a0154a5460dd33ec357c40d5d278ee248effb6a..pull/423945/head))
Merge: [`d0004e2d238f69c62e2b794b18f39456cd811d27`](https://github.com/NixOS/nixpkgs/commit/d0004e2d238f69c62e2b794b18f39456cd811d27)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/19210571168

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---

Error logs: `x86_64-darwin`

python312Packages.regina
<pre>The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-10467-3303644513/regina.CSK

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed  158.64 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    5.04 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    4.43 sec
5/6 Test #4: python-basic .....................   Passed  121.19 sec
6/6 Test #1: cpp-test .........................   Passed  528.36 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) = 528.46 sec

The following tests FAILED:
	  2 - utils-test (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

regina-normal
<pre>The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-10467-3303644512/regina.tz4

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed  160.15 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    5.40 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    4.15 sec
5/6 Test #4: python-basic .....................   Passed  121.21 sec
6/6 Test #1: cpp-test .........................   Passed  525.94 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) = 526.04 sec

The following tests FAILED:
	  2 - utils-test (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---

Error logs: `aarch64-darwin`

python312Packages.regina
<pre>The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-12859-1613737725/regina.CdA

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed   25.08 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    2.41 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    1.58 sec
5/6 Test #4: python-basic .....................   Passed   30.34 sec
6/6 Test #1: cpp-test .........................   Passed  198.25 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) = 198.28 sec

The following tests FAILED:
	  2 - utils-test (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

regina-normal
<pre>The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-12859-1613737726/regina.hHL

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed   26.28 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    2.31 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    1.37 sec
5/6 Test #4: python-basic .....................   Passed   30.69 sec
6/6 Test #1: cpp-test .........................   Passed  198.19 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) = 198.23 sec

The following tests FAILED:
	  2 - utils-test (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
