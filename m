From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacectl: 1.14.3 -> 1.14.4
Date: Fri, 04 Jul 2025 14:26:20 +0000
Message-ID: <422411.c3036486138@nixpkgs.nixlore.dev>
In-Reply-To: <422411@nixpkgs.nixlore.dev>
References: <422411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422411#issuecomment-3036486138
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422411`
Commit: `537d2669ca4630e9aaa9acff15f406290528ce25`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spacectl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spacectl

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- spacectl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- spacectl

---

Error logs: `x86_64-darwin`

spacectl
<pre>
goroutine 17 [running]:
net/http/httptest.newLocalListener()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x3965ae0, 0xc000114050})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/spacelift-io/spacectl/client/session.TestFromEnvironment.func1.2.1()
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/client/session/from_environment_test.go:52 +0x85
github.com/franela/goblin.runIt.func1.1()
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:232 +0x13
github.com/franela/goblin.timeTrack(0xc00007e360, 0xc00006a7a8)
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:355 +0x6b
github.com/franela/goblin.runIt.func1(0xc000120000)
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:232 +0x6e
created by github.com/franela/goblin.runIt in goroutine 7
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:229 +0x312
FAIL	github.com/spacelift-io/spacectl/client/session	0.702s
FAIL</pre>
