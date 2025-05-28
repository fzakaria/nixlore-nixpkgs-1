From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centrifugo: 6.2.0 -> 6.2.1
Date: Wed, 28 May 2025 12:33:45 +0000
Message-ID: <411575.c2916144398@nixpkgs.nixlore.dev>
In-Reply-To: <411575@nixpkgs.nixlore.dev>
References: <411575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411575#issuecomment-2916144398
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411575`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/15299849157

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- centrifugo

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- centrifugo

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- centrifugo

---

Error logs: `x86_64-darwin`

centrifugo
<pre>testing.tRunner.func1.2({0x106f26b80, 0xc0032a41c0})
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/testing/testing.go:1737 +0x35e
panic({0x106f26b80?, 0xc0032a41c0?})
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1070c5980, 0xc003103740})
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/centrifugal/centrifugo/v6/internal/api.TestAPIHandler(0xc002112c40)
	/private/tmp/nix-build-centrifugo-6.2.1.drv-0/source/internal/api/handler_test.go:33 +0xbd3
testing.tRunner(0xc002112c40, 0x1070be798)
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/9z2kb6hxij7pqi0fgcn9ijhpb7ajpazs-go-1.24.3/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/centrifugal/centrifugo/v6/internal/api	0.109s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- centrifugo

---

Error logs: `aarch64-darwin`

centrifugo
<pre>testing.tRunner.func1.2({0x100ef1a40, 0x14002d72210})
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1737 +0x334
panic({0x100ef1a40?, 0x14002d72210?})
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x101090580, 0x14003145c80})
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/centrifugal/centrifugo/v6/internal/api.TestAPIHandler(0x14002748380)
	/private/tmp/nix-build-centrifugo-6.2.1.drv-0/source/internal/api/handler_test.go:33 +0xaf0
testing.tRunner(0x14002748380, 0x101089398)
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/centrifugal/centrifugo/v6/internal/api	0.106s
FAIL</pre>
