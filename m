From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicon: 11.7 -> 13.2-unstable-2025-06-02
Date: Sun, 08 Jun 2025 21:26:53 +0000
Message-ID: <415118.c2954283649@nixpkgs.nixlore.dev>
In-Reply-To: <415118@nixpkgs.nixlore.dev>
References: <415118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415118#issuecomment-2954283649
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415118`

Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/15522630300

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- unicon-lang

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- unicon-lang

---

Error logs: `aarch64-linux`

unicon-lang
<pre>< ran 2 tests in 0.000140s
---
> ran 2 tests in 0.000073s
24c24
< ran 1 tests in 2.001025s
---
> ran 1 tests in 2.002242s
43c43
< ran 3 tests in 0.000441s
---
> ran 3 tests in 0.000144s
84c84
< ran 20 tests in 2.003867s
---
> ran 20 tests in 2.003353s
[Test unittest] Ignored
make[2]: Leaving directory '/build/source/tests/lib'
make[1]: *** [Makefile:15: Test] Error 2
make[1]: Leaving directory '/build/source/tests'
make: *** [Makefile:387: Test] Error 2</pre>
