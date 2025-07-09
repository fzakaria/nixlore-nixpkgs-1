From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazysql: 0.3.7 -> 0.3.8
Date: Wed, 09 Jul 2025 05:24:07 +0000
Message-ID: <422323.c3051163147@nixpkgs.nixlore.dev>
In-Reply-To: <422323@nixpkgs.nixlore.dev>
References: <422323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422323#issuecomment-3051163147
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422323`
Commit: `365e574bfd26aa9f110434096d5726ae45226e7f`

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lazysql

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- lazysql

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- lazysql

---

Error logs: `x86_64-darwin`

lazysql
<pre>Building subPackage .
Building subPackage ./app
Building subPackage ./commands
Building subPackage ./components
Building subPackage ./drivers
Building subPackage ./helpers
Building subPackage ./helpers/logger
Building subPackage ./keymap
Building subPackage ./lib
Building subPackage ./models
buildPhase completed in 51 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/var/nix/builds/nix-build-lazysql-0.3.8.drv-1/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/jorgerojas26/lazysql/drivers	0.805s
FAIL</pre>

---

Error logs: `aarch64-darwin`

lazysql
<pre>@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./app
Building subPackage ./commands
Building subPackage ./components
Building subPackage ./drivers
Building subPackage ./helpers
Building subPackage ./helpers/logger
Building subPackage ./keymap
Building subPackage ./lib
Building subPackage ./models
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/var/nix/builds/nix-build-lazysql-0.3.8.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/jorgerojas26/lazysql/drivers	0.217s
FAIL</pre>
