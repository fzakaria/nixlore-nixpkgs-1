From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Sat, 26 Jul 2025 01:08:19 +0000
Message-ID: <423747.c3120881180@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747#issuecomment-3120881180
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423747`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16534207547

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `x86_64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/v1/storage	0.539s
ok  	github.com/open-policy-agent/opa/v1/storage/disk	7.069s
ok  	github.com/open-policy-agent/opa/v1/storage/inmem	0.656s
?   	github.com/open-policy-agent/opa/v1/storage/inmem/test	[no test files]
ok  	github.com/open-policy-agent/opa/v1/storage/internal/errors	0.516s [no tests to run]
?   	github.com/open-policy-agent/opa/v1/storage/internal/ptr	[no test files]
ok  	github.com/open-policy-agent/opa/v1/test/authz	1.229s
?   	github.com/open-policy-agent/opa/v1/test/cases	[no test files]
?   	github.com/open-policy-agent/opa/v1/test/cases/internal/fmtcases	[no test files]
?   	github.com/open-policy-agent/opa/v1/test/cases/internal/keywordrefs	[no test files]
ok  	github.com/open-policy-agent/opa/v1/test/scheduler	1.198s
ok  	github.com/open-policy-agent/opa/v1/tester	207.408s
--- FAIL: TestGraphQLParseSchemaAlloc (0.01s)
    --- FAIL: TestGraphQLParseSchemaAlloc/default_schema (0.01s)
        graphql_test.go:906: Parsing schema 'default schema' expected alloc < 1048576, got 18446744073708039416
--- FAIL: TestSocketHTTPGetRequest (0.01s)
    http_test.go:3475: listen unix /nix/build/nix-build-open-policy-agent-1.6.0.drv-4940-2605000224/TestSocketHTTPGetRequest1671112330/001/298356703: bind: invalid argument
FAIL
FAIL	github.com/open-policy-agent/opa/v1/topdown	8.269s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `aarch64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/v1/server/identifier	0.023s
?   	github.com/open-policy-agent/opa/v1/server/types	[no test files]
?   	github.com/open-policy-agent/opa/v1/server/writer	[no test files]
ok  	github.com/open-policy-agent/opa/v1/storage	0.009s
ok  	github.com/open-policy-agent/opa/v1/storage/disk	4.116s
ok  	github.com/open-policy-agent/opa/v1/storage/inmem	0.023s
?   	github.com/open-policy-agent/opa/v1/storage/inmem/test	[no test files]
ok  	github.com/open-policy-agent/opa/v1/storage/internal/errors	0.013s [no tests to run]
?   	github.com/open-policy-agent/opa/v1/storage/internal/ptr	[no test files]
ok  	github.com/open-policy-agent/opa/v1/test/authz	0.075s
?   	github.com/open-policy-agent/opa/v1/test/cases	[no test files]
?   	github.com/open-policy-agent/opa/v1/test/cases/internal/fmtcases	[no test files]
?   	github.com/open-policy-agent/opa/v1/test/cases/internal/keywordrefs	[no test files]
ok  	github.com/open-policy-agent/opa/v1/test/scheduler	0.041s
ok  	github.com/open-policy-agent/opa/v1/tester	142.373s
--- FAIL: TestSocketHTTPGetRequest (0.00s)
    http_test.go:3475: listen unix /nix/build/nix-build-open-policy-agent-1.6.0.drv-2647-2081378135/TestSocketHTTPGetRequest2905542449/001/3190224442: bind: invalid argument
FAIL
FAIL	github.com/open-policy-agent/opa/v1/topdown	4.450s
FAIL</pre>
