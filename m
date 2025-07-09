From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 1.5.0 -> 1.6.1
Date: Wed, 09 Jul 2025 19:04:57 +0000
Message-ID: <423723.c3053706283@nixpkgs.nixlore.dev>
In-Reply-To: <423723@nixpkgs.nixlore.dev>
References: <423723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423723#issuecomment-3053706283
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423723`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16177532362

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- pocket-id

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- pocket-id

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `x86_64-darwin`

pocket-id
<pre>Building subPackage ./internal/utils
Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 2 minutes 2 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-pocket-id-1.6.1.drv-0/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	0.041s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `aarch64-darwin`

pocket-id
<pre>Building subPackage ./internal/utils
Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 42 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-pocket-id-1.6.1.drv-0/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	0.026s
FAIL</pre>
