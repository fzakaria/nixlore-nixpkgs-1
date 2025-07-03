From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.27.0 -> 1.28.0
Date: Thu, 03 Jul 2025 05:25:31 +0000
Message-ID: <421946.c3030805268@nixpkgs.nixlore.dev>
In-Reply-To: <421946@nixpkgs.nixlore.dev>
References: <421946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421946#issuecomment-3030805268
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421946`
Commit: `09da18ac15461da3aad55ca6becc924737d44bc1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- stripe-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- stripe-cli

---

Error logs: `x86_64-darwin`

stripe-cli
<pre>testing.tRunner.func1.2({0x103118440, 0xc000057590})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1737 +0x35e
panic({0x103118440?, 0xc000057590?})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x103224200, 0xc000057550})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/stripe/stripe-cli/pkg/cmd/resource.TestRunEventsResendCmd(0xc0001b8700)
	/private/tmp/nix-build-stripe-cli-1.28.0.drv-0/source/pkg/cmd/resource/events_resend_test.go:19 +0x85
testing.tRunner(0xc0001b8700, 0x10321e798)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/stripe/stripe-cli/pkg/cmd/resource	0.738s
FAIL</pre>
