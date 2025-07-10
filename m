From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conftest: 0.59.0 -> 0.62.0
Date: Thu, 10 Jul 2025 10:49:21 +0000
Message-ID: <423994.c3056900716@nixpkgs.nixlore.dev>
In-Reply-To: <423994@nixpkgs.nixlore.dev>
References: <423994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423994#issuecomment-3056900716
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423994`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16192929321

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- conftest
- nixpkgs-manual

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- conftest
- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- conftest

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-darwin`

conftest
<pre>Building subPackage ./parser/properties
Building subPackage ./parser/spdx
Building subPackage ./parser/textproto
Building subPackage ./parser/toml
Building subPackage ./parser/vcl
Building subPackage ./parser/xml
Building subPackage ./parser/yaml
Building subPackage ./plugin
Building subPackage ./policy
Building subPackage ./runner
buildPhase completed in 1 minutes 42 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/open-policy-agent/conftest/builtins	0.025s
ok  	github.com/open-policy-agent/conftest/document	0.021s
--- FAIL: TestDownloadFailsWhenFileExists (0.00s)
    downloader_test.go:26: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/open-policy-agent/conftest/downloader	0.044s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- conftest

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

conftest
<pre>Building subPackage ./parser/properties
Building subPackage ./parser/spdx
Building subPackage ./parser/textproto
Building subPackage ./parser/toml
Building subPackage ./parser/vcl
Building subPackage ./parser/xml
Building subPackage ./parser/yaml
Building subPackage ./plugin
Building subPackage ./policy
Building subPackage ./runner
buildPhase completed in 58 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/open-policy-agent/conftest/builtins	0.035s
ok  	github.com/open-policy-agent/conftest/document	0.017s
--- FAIL: TestDownloadFailsWhenFileExists (0.00s)
    downloader_test.go:26: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/open-policy-agent/conftest/downloader	0.032s
FAIL</pre>
