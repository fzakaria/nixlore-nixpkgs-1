From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.57.0 -> 0.61.2
Date: Sat, 26 Jul 2025 18:44:28 +0000
Message-ID: <424564.c3122337536@nixpkgs.nixlore.dev>
In-Reply-To: <424564@nixpkgs.nixlore.dev>
References: <424564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424564#issuecomment-3122337536
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424564`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16542679046

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zarf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zarf

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zarf

---

Error logs: `x86_64-darwin`

zarf
<pre>Building subPackage ./src/types
buildPhase completed in 10 minutes 2 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x70b
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x70b
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/99xy53ji0k5s9njznr8488dahf27xsbh-zarf-0.58.0/share/bash-completion/completions/zarf.bash' does not exist or has zero size
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x70b</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zarf

---

Error logs: `aarch64-darwin`

zarf
<pre>Building subPackage ./src/types
buildPhase completed in 4 minutes 35 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x648
panic: open /etc/protocols: operation not permitted

goroutine 1 [panic: running]:
open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x648
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x648
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/sgwf1303991mzs4zbwnm9sp1rsbk97jg-zarf-0.58.0/share/bash-completion/completions/zarf.bash' does not exist or has zero size</pre>
