From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] apko: 0.27.9 -> 0.29.1
Date: Mon, 30 Jun 2025 16:12:09 +0000
Message-ID: <421282.c3019808087@nixpkgs.nixlore.dev>
In-Reply-To: <421282@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282#issuecomment-3019808087
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421282`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15977879406

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- apko

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- apko

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- apko

---

Error logs: `x86_64-darwin`

apko
<pre>testing.tRunner.func1.2({0x446db40, 0xc0003eb060})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1737 +0x35e
panic({0x446db40?, 0xc0003eb060?})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x46aef20, 0xc0000b1240})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x25
chainguard.dev/apko/internal/cli_test.TestPublish(0xc000748700)
	/private/tmp/nix-build-apko-0.28.0.drv-0/source/internal/cli/publish_test.go:56 +0xdf
testing.tRunner(0xc000748700, 0x46a4948)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1851 +0x413
FAIL	chainguard.dev/apko/internal/cli	0.142s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- apko

---

Error logs: `aarch64-darwin`

apko
<pre>testing.tRunner.func1.2({0x104f43a20, 0x1400049cb30})
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1737 +0x334
panic({0x104f43a20?, 0x1400049cb30?})
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x105184ba0, 0x140003869c0})
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x28
chainguard.dev/apko/internal/cli_test.TestPublish(0x140002cb180)
	/private/tmp/nix-build-apko-0.28.0.drv-0/source/internal/cli/publish_test.go:56 +0xb8
testing.tRunner(0x140002cb180, 0x10517a5c8)
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1851 +0x374
FAIL	chainguard.dev/apko/internal/cli	0.095s
FAIL</pre>
