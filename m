From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent-metrics: 5.9.13 -> 5.10.0
Date: Sat, 26 Jul 2025 18:36:58 +0000
Message-ID: <424256.c3122264603@nixpkgs.nixlore.dev>
In-Reply-To: <424256@nixpkgs.nixlore.dev>
References: <424256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424256#issuecomment-3122264603
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424256`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16542672154

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---

Error logs: `x86_64-darwin`

buildkite-agent-metrics
<pre>testing.tRunner.func1.2({0x54409c0, 0xc0000324b0})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1737 +0x35e
panic({0x54409c0?, 0xc0000324b0?})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x54c3440, 0x54bfaf8})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/buildkite/buildkite-agent-metrics/v5/collector.TestCollectorWithEmptyResponseForAllQueues(0xc000003a40)
	/nix/build/nix-build-buildkite-agent-metrics-5.10.0.drv-46648-147221154/source/collector/collector_test.go:13 +0x38
testing.tRunner(0xc000003a40, 0x54bfa48)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/buildkite/buildkite-agent-metrics/v5/collector	0.497s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---

Error logs: `aarch64-darwin`

buildkite-agent-metrics
<pre>testing.tRunner.func1.2({0x102afd8a0, 0x140000304b0})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1737 +0x334
panic({0x102afd8a0?, 0x140000304b0?})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x102b800c0, 0x102b7c778})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/buildkite/buildkite-agent-metrics/v5/collector.TestCollectorWithEmptyResponseForAllQueues(0x14000003880)
	/nix/build/nix-build-buildkite-agent-metrics-5.10.0.drv-72532-650446158/source/collector/collector_test.go:13 +0x38
testing.tRunner(0x14000003880, 0x102b7c6c8)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/buildkite/buildkite-agent-metrics/v5/collector	0.020s
FAIL</pre>
