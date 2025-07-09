From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Wed, 09 Jul 2025 13:08:53 +0000
Message-ID: <423747.c3052613811@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747#issuecomment-3052613811
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423747`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16169555931

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `x86_64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/v1/server/identifier	0.758s
?   	github.com/open-policy-agent/opa/v1/server/types	[no test files]
?   	github.com/open-policy-agent/opa/v1/server/writer	[no test files]
ok  	github.com/open-policy-agent/opa/v1/storage	0.759s
ok  	github.com/open-policy-agent/opa/v1/storage/disk	10.057s
ok  	github.com/open-policy-agent/opa/v1/storage/inmem	0.818s
?   	github.com/open-policy-agent/opa/v1/storage/inmem/test	[no test files]
ok  	github.com/open-policy-agent/opa/v1/storage/internal/errors	0.543s [no tests to run]
?   	github.com/open-policy-agent/opa/v1/storage/internal/ptr	[no test files]
ok  	github.com/open-policy-agent/opa/v1/test/authz	1.822s
?   	github.com/open-policy-agent/opa/v1/test/cases	[no test files]
?   	github.com/open-policy-agent/opa/v1/test/cases/internal/fmtcases	[no test files]
?   	github.com/open-policy-agent/opa/v1/test/cases/internal/keywordrefs	[no test files]
ok  	github.com/open-policy-agent/opa/v1/test/scheduler	1.381s
ok  	github.com/open-policy-agent/opa/v1/tester	242.753s
--- FAIL: TestSocketHTTPGetRequest (0.04s)
    http_test.go:3475: listen unix /nix/build/nix-build-open-policy-agent-1.6.0.drv-0/TestSocketHTTPGetRequest3134526329/001/503740906: bind: operation not permitted
FAIL
FAIL	github.com/open-policy-agent/opa/v1/topdown	9.730s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `aarch64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/v1/dependencies	0.029s
ok  	github.com/open-policy-agent/opa/v1/download	0.013s
?   	github.com/open-policy-agent/opa/v1/features/tracing	[no test files]
ok  	github.com/open-policy-agent/opa/v1/format	0.086s
?   	github.com/open-policy-agent/opa/v1/hooks	[no test files]
?   	github.com/open-policy-agent/opa/v1/ir	[no test files]
ok  	github.com/open-policy-agent/opa/v1/ir/encoding	0.015s
ok  	github.com/open-policy-agent/opa/v1/keys	0.013s
ok  	github.com/open-policy-agent/opa/v1/loader	0.038s
ok  	github.com/open-policy-agent/opa/v1/loader/extension	0.020s
?   	github.com/open-policy-agent/opa/v1/loader/filter	[no test files]
ok  	github.com/open-policy-agent/opa/v1/logging	0.008s
?   	github.com/open-policy-agent/opa/v1/logging/test	[no test files]
ok  	github.com/open-policy-agent/opa/v1/metrics	0.018s
--- FAIL: TestManagerWithOPATelemetryUpdateLoop (8.03s)
    --- FAIL: TestManagerWithOPATelemetryUpdateLoop/v0_manager (4.01s)
        plugins_test.go:331: Expected number of server calls: 2 but got: 1
FAIL
FAIL	github.com/open-policy-agent/opa/v1/plugins	8.080s
FAIL</pre>
