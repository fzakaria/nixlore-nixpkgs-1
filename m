From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 12 Aug 2025 23:30:54 +0000
Message-ID: <401753.c3181457403@nixpkgs.nixlore.dev>
In-Reply-To: <401753@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#issuecomment-3181457403
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401753`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16923259329

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gz-math
- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gz-math
- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- gz-math
- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)

  :white_check_mark: 1 package built:

- gz-math

---

Error logs: `aarch64-darwin`

python312Packages.gz-math
<pre>        Start 136: UNIT_Conversions_TEST
134/139 Test #136: UNIT_Conversions_TEST ..................................   Passed    0.01 sec
        Start 137: check_UNIT_Conversions_TEST
135/139 Test #137: check_UNIT_Conversions_TEST ............................   Passed    0.01 sec
        Start 138: UNIT_Util_TEST
136/139 Test #138: UNIT_Util_TEST .........................................   Passed    0.01 sec
        Start 139: check_UNIT_Util_TEST
137/139 Test #139: check_UNIT_Util_TEST ...................................   Passed    0.01 sec
138/139 Test #135: ruby_TEST.rb ...........................................   Passed    0.07 sec
139/139 Test  #93: UNIT_Stopwatch_TEST ....................................   Passed    2.36 sec

99% tests passed, 2 tests failed out of 139

Total Test time (real) =   2.71 sec

The following tests FAILED:
	129 - GaussMarkovProcess_TEST.rb (Failed)
	130 - Rand_TEST.rb (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
