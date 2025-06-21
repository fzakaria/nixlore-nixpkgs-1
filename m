From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] clamav: 1.4.2 -> 1.4.3
Date: Sat, 21 Jun 2025 16:16:09 +0000
Message-ID: <418087.c2993656026@nixpkgs.nixlore.dev>
In-Reply-To: <418087@nixpkgs.nixlore.dev>
References: <418087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418087#issuecomment-2993656026
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps `__darwinAllowLocalNetworking = true;` could be helpful with the sandbox?

## `nixpkgs-review` result for [#418087](https://github.com/NixOS/nixpkgs/pull/418087)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418087 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15797199508

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- clamav
- clamtk
- clamtk.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- clamav
- clamtk
- clamtk.man

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clamav

---

Error logs: `x86_64-darwin`

clamav
<pre>FAILED clamd_test.py::TC::test_clamd_10_allmatch_not_sticky - AssertionError:...
FAILED clamd_test.py::TC::test_clamd_11_alertexceedsmax_maxfilesize - Asserti...
FAILED clamd_test.py::TC::test_clamd_12_onenote_disabled - AssertionError: as...
=================== 12 failed, 1 passed in 69.76s (0:01:09) ====================

80% tests passed, 1 tests failed out of 5

Total Test time (real) =  71.46 sec

The following tests FAILED:
	  4 - clamd (Failed)
Errors while running CTest
make[3]: *** [CMakeFiles/check.dir/build.make:70: CMakeFiles/check] Error 8
make[3]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make[2]: *** [CMakeFiles/Makefile2:1312: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make[1]: *** [CMakeFiles/Makefile2:1319: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make: *** [Makefile:563: check] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clamav

---

Error logs: `aarch64-darwin`

clamav
<pre>FAILED clamd_test.py::TC::test_clamd_10_allmatch_not_sticky - AssertionError:...
FAILED clamd_test.py::TC::test_clamd_11_alertexceedsmax_maxfilesize - Asserti...
FAILED clamd_test.py::TC::test_clamd_12_onenote_disabled - AssertionError: as...
=================== 12 failed, 1 passed in 70.05s (0:01:10) ====================

80% tests passed, 1 tests failed out of 5

Total Test time (real) =  76.92 sec

The following tests FAILED:
	  4 - clamd (Failed)
Errors while running CTest
make[3]: *** [CMakeFiles/check.dir/build.make:70: CMakeFiles/check] Error 8
make[3]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make[2]: *** [CMakeFiles/Makefile2:1312: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make[1]: *** [CMakeFiles/Makefile2:1319: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make: *** [Makefile:563: check] Error 2</pre>
