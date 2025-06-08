From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnethack: 5.3.2 -> 6.0.14
Date: Sun, 08 Jun 2025 21:39:15 +0000
Message-ID: <415119.c2954288181@nixpkgs.nixlore.dev>
In-Reply-To: <415119@nixpkgs.nixlore.dev>
References: <415119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415119#issuecomment-2954288181
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415119`

Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/15522755789

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- unnethack

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- unnethack

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- unnethack

---

Error logs: `x86_64-darwin`

unnethack
<pre>checking for valid window system configuration... yes
checking for inttypes.h... (cached) yes
checking for stdint.h... (cached) yes
checking for unistd.h... (cached) yes
checking for string.h... (cached) yes
checking for utime.h... yes
checking for regex.h... yes
checking for clang options needed to detect all undeclared functions... none needed
checking whether regcomp is declared... yes
checking whether strncmpi is declared... no
checking whether strnicmp is declared... no
checking for msleep... no
checking for usleep... yes
checking for fcntl... yes
checking for uint32_t... yes
checking for uint64_t... yes
checking for nroff... no
checking for tbl... no
checking for col... no
configure: error: Couldn't find 'col'</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- unnethack

---

Error logs: `aarch64-darwin`

unnethack
<pre>checking for valid window system configuration... yes
checking for inttypes.h... (cached) yes
checking for stdint.h... (cached) yes
checking for unistd.h... (cached) yes
checking for string.h... (cached) yes
checking for utime.h... yes
checking for regex.h... yes
checking for clang options needed to detect all undeclared functions... none needed
checking whether regcomp is declared... yes
checking whether strncmpi is declared... no
checking whether strnicmp is declared... no
checking for msleep... no
checking for usleep... yes
checking for fcntl... yes
checking for uint32_t... yes
checking for uint64_t... yes
checking for nroff... no
checking for tbl... no
checking for col... no
configure: error: Couldn't find 'col'</pre>
