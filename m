From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] star: add aarch64 and darwin support
Date: Mon, 30 Jun 2025 05:08:07 +0000
Message-ID: <421164.c3017817516@nixpkgs.nixlore.dev>
In-Reply-To: <421164@nixpkgs.nixlore.dev>
References: <421164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421164#issuecomment-3017817516
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421164`

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/15964289893

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- star

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- star

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- star

---

Error logs: `x86_64-darwin`

star
<pre>SuffixArrayFuns.cpp:234:5: warning: 'register' storage class specifier is deprecated and incompatible with C++17 [-Wdeprecated-register]
  234 |     register int64 ii;
      |     ^~~~~~~~
SuffixArrayFuns.cpp:359:5: warning: 'register' storage class specifier is deprecated and incompatible with C++17 [-Wdeprecated-register]
  359 |     register uint saind=0;
      |     ^~~~~~~~
SuffixArrayFuns.cpp:362:9: warning: 'register' storage class specifier is deprecated and incompatible with C++17 [-Wdeprecated-register]
  362 |         register uint128 g1=*( (uint128*) (gSeq+SAstr) );
      |         ^~~~~~~~
SuffixArrayFuns.cpp:365:13: warning: 'register' storage class specifier is deprecated and incompatible with C++17 [-Wdeprecated-register]
  365 |             register char g2=(char) g1;
      |             ^~~~~~~~
SuffixArrayFuns.cpp:379:9: warning: 'register' storage class specifier is deprecated and incompatible with C++17 [-Wdeprecated-register]
  379 |         register uint128 g1=*( (uint128*) (gSeq+mapGen.nGenome-SAstr-16) );
      |         ^~~~~~~~
SuffixArrayFuns.cpp:382:13: warning: 'register' storage class specifier is deprecated and incompatible with C++17 [-Wdeprecated-register]
  382 |             register char g2=(char) (g1>>(8*(15-ii)));
      |             ^~~~~~~~
7 warnings generated.
1 warning generated.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- star
