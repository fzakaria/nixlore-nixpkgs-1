From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard: 0.15.25 -> 0.15.26
Date: Wed, 25 Jun 2025 12:20:21 +0000
Message-ID: <419851.c3004570851@nixpkgs.nixlore.dev>
In-Reply-To: <419851@nixpkgs.nixlore.dev>
References: <419851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419851#issuecomment-3004570851
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419851`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15875917096

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- starboard

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- starboard

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- starboard

---

Error logs: `x86_64-darwin`

starboard
<pre>/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching registries when the request succeeds should make a request to fetch registries
/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching registries when the response is unauthorized should return error
/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching vulnerabilities when the request succeeds should make a request to fetch vulnerabilities
/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching vulnerabilities when the request is unauthorized should return error
/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71

Ran 5 of 5 Specs in 0.003 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestClient (0.01s)
FAIL
FAIL	github.com/aquasecurity/starboard/pkg/plugin/aqua/client	0.018s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- starboard

---

Error logs: `aarch64-darwin`

starboard
<pre>/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching registries when the request succeeds should make a request to fetch registries
/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching registries when the response is unauthorized should return error
/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching vulnerabilities when the request succeeds should make a request to fetch vulnerabilities
/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71

[Panic!] The Aqua API client [BeforeEach] fetching vulnerabilities when the request is unauthorized should return error
/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71

Ran 5 of 5 Specs in 0.002 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestClient (0.00s)
FAIL
FAIL	github.com/aquasecurity/starboard/pkg/plugin/aqua/client	0.013s
FAIL</pre>
