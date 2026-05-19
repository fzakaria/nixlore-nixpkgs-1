From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 19 May 2026 10:21:33 +0000
Message-ID: <401753.c4486777873@nixpkgs.nixlore.dev>
In-Reply-To: <401753@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#issuecomment-4486777873
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401753`
Commit: `2d96423616b884a3e5e8ef320d59c4037b434709`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gz-math (python313Packages.gz-math, python314Packages.gz-math)
- gz-utils

  :white_check_mark: 1 package built:

- gz-cmake

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gz-cmake
- gz-math (python313Packages.gz-math, python314Packages.gz-math)
- gz-utils

---

gz-utils
<pre>[----------] 6 tests from Subprocess (393 ms total)

[----------] Global test environment tear-down
[==========] 6 tests from 1 test suite ran. (396 ms total)
[  PASSED  ] 4 tests.
[  FAILED  ] 2 tests, listed below:
[  FAILED  ] Subprocess.CreateInvalid
[  FAILED  ] Subprocess.CreateInvalidSpaces

 2 FAILED TESTS

94% tests passed, 1 tests failed out of 17

Total Test time (real) =   0.49 sec

The following tests FAILED:
	  8 - INTEGRATION_subprocess_TEST (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
