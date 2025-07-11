From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.26.0 -> 1.27.7
Date: Fri, 11 Jul 2025 18:09:00 +0000
Message-ID: <421021.c3063255375@nixpkgs.nixlore.dev>
In-Reply-To: <421021@nixpkgs.nixlore.dev>
References: <421021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421021#issuecomment-3063255375
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421021`
Commit: `6c07b69c8efb9c3e721671797ac7dcfd76c74a5f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mailpit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mailpit

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mailpit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mailpit

---

Error logs: `x86_64-darwin`

mailpit
<pre>Building subPackage ./internal/tools
Building subPackage ./sendmail
Building subPackage ./sendmail/cmd
Building subPackage ./server
Building subPackage ./server/apiv1
Building subPackage ./server/handlers
Building subPackage ./server/webhook
Building subPackage ./server/websockets
buildPhase completed in 1 minutes 30 seconds
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok  	github.com/axllent/mailpit/internal/html2text	0.544s
ok  	github.com/axllent/mailpit/internal/htmlcheck	0.442s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-mailpit-1.27.1.drv-1/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/axllent/mailpit/internal/linkcheck	0.594s
FAIL</pre>

---

Error logs: `aarch64-darwin`

mailpit
<pre>Building subPackage ./internal/storage
Building subPackage ./internal/tools
Building subPackage ./sendmail
Building subPackage ./sendmail/cmd
Building subPackage ./server
Building subPackage ./server/apiv1
Building subPackage ./server/handlers
Building subPackage ./server/webhook
Building subPackage ./server/websockets
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok  	github.com/axllent/mailpit/internal/html2text	3.019s
ok  	github.com/axllent/mailpit/internal/htmlcheck	0.636s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-mailpit-1.27.1.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/axllent/mailpit/internal/linkcheck	0.161s
FAIL</pre>
