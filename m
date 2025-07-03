From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murex: 6.4.2063 -> 7.0.2107
Date: Thu, 03 Jul 2025 06:11:14 +0000
Message-ID: <421945.c3030979220@nixpkgs.nixlore.dev>
In-Reply-To: <421945@nixpkgs.nixlore.dev>
References: <421945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421945#issuecomment-3030979220
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421945`
Commit: `f7a9bed32efd78bf1fafb504e1a41228c2c0e7d2`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- murex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- murex

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- murex

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- murex

---

Error logs: `x86_64-darwin`

murex
<pre>Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/ka9cddj9r7jicy4an2jxypbzxadfws14-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Building subPackage ./.
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-murex-7.0.2107.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/lmorg/murex	0.865s
FAIL</pre>

---

Error logs: `aarch64-darwin`

murex
<pre>      Command: GOFLAGS//-trimpath/
      Error: fork/exec GOFLAGS//-trimpath/: no such file or directory
/usr/local/Homebrew/Library/Homebrew/cmd/shellenv.sh: line 18: /bin/ps: Operation not permitted
Error in `export` (<stdin> 3,26):
      Command: export # We do not set trimpath for tests, in case they reference test assets
      Error: missing variable name
Error in `GOFLAGS//-trimpath/` (<stdin> 1,105):
      Command: GOFLAGS//-trimpath/
      Error: fork/exec GOFLAGS//-trimpath/: no such file or directory
/opt/homebrew/Library/Homebrew/cmd/shellenv.sh: line 18: /bin/ps: Operation not permitted
Error in `export` (<stdin> 3,26):
      Command: export # We do not set trimpath for tests, in case they reference test assets
      Error: missing variable name
Error in `GOFLAGS//-trimpath/` (<stdin> 1,105):
      Command: GOFLAGS//-trimpath/
      Error: fork/exec GOFLAGS//-trimpath/: no such file or directory
testing
FAIL
FAIL	github.com/lmorg/murex	1.167s
FAIL</pre>
