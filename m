From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] d2: 0.9.0 -> 0.11.0
Date: Fri, 11 Dec 2026 23:04:44 +0000
Message-ID: <600987.c7638073428@nixpkgs.nixlore.dev>
In-Reply-To: <600987@nixpkgs.nixlore.dev>
References: <600987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600987#issuecomment-7638073428
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211230444.fBG_7QJEUkOZVUZm4fYYCu0eLcyoZat85yZREpqmanA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600987`
Commit: `5f763f95d61c2e873218624010fc38e0d154b2aa`

---
### `x86_64-linux`

  ✅ 1 package built:

- d2

---
### `aarch64-linux`

  ✅ 1 package built:

- d2

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- d2

---

d2
<pre>testing.tRunner.func1.2({0x1031ca7c0, 0x2cfed9a7cd60})
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/testing/testing.go:2125 +0x1a0
testing.tRunner.func1()
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/testing/testing.go:2128 +0x2c8
panic({0x1031ca7c0?, 0x2cfed9a7cd60?})
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/runtime/panic.go:859 +0x120
net/http/httptest.newLocalListener()
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/net/http/httptest/server.go:226 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/net/http/httptest/server.go:284
net/http/httptest.NewServer({0x10337e128, 0x2cfed9a72618})
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/net/http/httptest/server.go:267 +0x28
github.com/d2lang/d2/internal/d2cli.TestMCPImageAccess(0x2cfed9bc6488)
	/nix/var/nix/builds/nix-65114-1125232214/source/internal/d2cli/mcp_render_test.go:236 +0x5ac
testing.tRunner(0x2cfed9bc6488, 0x103390da8)
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/testing/testing.go:2195 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/testing/testing.go:2260 +0x3b8
FAIL	github.com/d2lang/d2/internal/d2cli	3.704s
FAIL</pre>
