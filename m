From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.5.1 -> 1.6.0
Date: Tue, 01 Jul 2025 10:25:02 +0000
Message-ID: <421255.c3023241535@nixpkgs.nixlore.dev>
In-Reply-To: <421255@nixpkgs.nixlore.dev>
References: <421255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421255#issuecomment-3023241535
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421255`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15995907616

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- open-policy-agent

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- open-policy-agent

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `x86_64-darwin`

open-policy-agent
<pre>{"decision_id":"288d7f69-7583-48d3-8e52-1093e32e8f66","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":36004,"timer_rego_query_eval_ns":5566,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.353317Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"16d8f232-6e97-4075-8286-4a6ee35f5a9d","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":63863,"timer_rego_query_eval_ns":4819,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.354246Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"e1497b04-943f-47dc-a87d-d2d342c9a40d","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":32004,"timer_rego_query_eval_ns":4676,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.355053Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"d6ac8ade-6c63-4c5e-96a5-7da2c4fbe4e8","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":35510,"timer_rego_query_eval_ns":5159,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.355908Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"79ff3538-8563-4085-9a74-02eae2fae7b0","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":33506,"timer_rego_query_eval_ns":4519,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.357129Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"bcfc6c98-cd17-49ad-aae7-d00fc4238b03","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":36161,"timer_rego_query_eval_ns":6178,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.359614Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"a63073b3-bf56-4378-87bf-bd20b8a68a3a","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":49588,"timer_rego_query_eval_ns":8279,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.362582Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"0aaab234-876d-4a21-b4fd-b28f1eb3eadf","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":37202,"timer_rego_query_eval_ns":5209,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.363387Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"4b8e09b3-1498-4556-afdc-8fa3bd6c875f","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":35965,"timer_rego_query_eval_ns":4579,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.364253Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"6e7fd056-360a-4e9f-94e2-1cf98772915b","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":96390,"timer_rego_query_eval_ns":4684,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.365092Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"2da0542c-9ce0-4346-8b6d-76780f9ceaca","input":{},"labels":{"id":"65287bf0-f381-4891-8735-245cebc13fda","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":36279,"timer_rego_query_eval_ns":4726,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-01T09:57:35Z","timestamp":"2025-07-01T09:57:35.36683Z","type":"openpolicyagent.org/decision_logs"}
--- FAIL: TestBenchMainWithBundleRegoVersion (0.00s)
    --- FAIL: TestBenchMainWithBundleRegoVersion/bundle_dir,_v1,_no_keywords_imported,_e2e (8.41s)
        bench_test.go:1263: Unexpected return code 1, expected 0
--- FAIL: TestBenchMainCompatibleFlags (0.00s)
    --- FAIL: TestBenchMainCompatibleFlags/v1,_no_keywords_imported,_e2e (27.77s)
        bench_test.go:1059: Unexpected return code 1, expected 0
FAIL
FAIL	github.com/open-policy-agent/opa/cmd	340.893s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `aarch64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/v1/plugins/rest	4.422s
ok  	github.com/open-policy-agent/opa/v1/plugins/server/decoding	0.009s
ok  	github.com/open-policy-agent/opa/v1/plugins/server/encoding	0.011s
ok  	github.com/open-policy-agent/opa/v1/plugins/server/metrics	0.017s
ok  	github.com/open-policy-agent/opa/v1/plugins/status	1.054s
ok  	github.com/open-policy-agent/opa/v1/profiler	0.147s
ok  	github.com/open-policy-agent/opa/v1/refactor	0.024s
ok  	github.com/open-policy-agent/opa/v1/rego	1.206s
ok  	github.com/open-policy-agent/opa/v1/repl	0.075s
?   	github.com/open-policy-agent/opa/v1/resolver	[no test files]
ok  	github.com/open-policy-agent/opa/v1/runtime	1.141s
ok  	github.com/open-policy-agent/opa/v1/schemas	0.008s
ok  	github.com/open-policy-agent/opa/v1/sdk	0.380s
?   	github.com/open-policy-agent/opa/v1/sdk/test	[no test files]
# github.com/open-policy-agent/opa/v1/server [github.com/open-policy-agent/opa/v1/server.test]
v1/server/server_bench_test.go:26:10: undefined: newReqV1
v1/server/server_bench_test.go:35:50: undefined: fixture
v1/server/server_bench_test.go:68:10: undefined: fixture
FAIL	github.com/open-policy-agent/opa/v1/server [build failed]
FAIL</pre>
