From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: 1.27.0 -> 1.28.0
Date: Wed, 09 Jul 2025 11:06:36 +0000
Message-ID: <423617.c3052216705@nixpkgs.nixlore.dev>
In-Reply-To: <423617@nixpkgs.nixlore.dev>
References: <423617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423617#issuecomment-3052216705
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423617`
Commit: `6d1e1dab8043094ea4ac918f28c5e63b615b3a81`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- syft

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- syft

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- syft

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- syft

---

Error logs: `x86_64-darwin`

syft
<pre>go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
buildPhase completed in 1 minutes 39 seconds
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
panic: panic: open /etc/protocols: operation not permittedpanic:
open /etc/protocols: operation not permitted

open /etc/protocols: operation not permittedgoroutine
1goroutine
 [1 [
runninggoroutine ]:
1 [runningrunning]:
]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc/honnef.co/go/netdb.init.0modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.gomodernc.org/libc/honnef.co/go/netdb.init.0:(()
)
		modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.gomodernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go700: +7000x70b: +
7000x70b +
0x70b
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/ny9vj1a7i24pjlzja1gf31aqzhlhx0cp-syft-1.28.0/share/bash-completion/completions/syft.bash' does not exist or has zero size</pre>
