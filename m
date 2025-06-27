From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-bench: 0.10.7 -> 0.11.1
Date: Fri, 27 Jun 2025 15:12:12 +0000
Message-ID: <420217.c3013417120@nixpkgs.nixlore.dev>
In-Reply-To: <420217@nixpkgs.nixlore.dev>
References: <420217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420217#issuecomment-3013417120
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420217`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15929464844

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- kube-bench

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- kube-bench

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kube-bench

---

Error logs: `x86_64-darwin`

kube-bench
<pre>testing.tRunner.func1.2({0xfea2160, 0xc0001dc3b0})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1737 +0x35e
panic({0xfea2160?, 0xc0001dc3b0?})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x103af2c0, 0x103a42f0})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/aquasecurity/kube-bench/cmd.TestGetWebData.func3(0xc000384fc0)
	/private/tmp/nix-build-kube-bench-0.11.1.drv-0/source/cmd/kubernetes_version_test.go:107 +0x5e
testing.tRunner(0xc000384fc0, 0xc0004f95f0)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 71
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/aquasecurity/kube-bench/cmd	0.088s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kube-bench

---

Error logs: `aarch64-darwin`

kube-bench
<pre>testing.tRunner.func1.2({0x104115040, 0x14000231230})
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1737 +0x334
panic({0x104115040?, 0x14000231230?})
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x104621fa0, 0x104616fd0})
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/aquasecurity/kube-bench/cmd.TestGetWebData.func3(0x14000483500)
	/private/tmp/nix-build-kube-bench-0.11.1.drv-0/source/cmd/kubernetes_version_test.go:107 +0x58
testing.tRunner(0x14000483500, 0x140005057a0)
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 83
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/aquasecurity/kube-bench/cmd	0.078s
FAIL</pre>
