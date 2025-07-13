From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] coredns: 1.11.3 -> 1.12.2
Date: Sun, 13 Jul 2025 16:38:21 +0000
Message-ID: <416006.c3067157015@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006#issuecomment-3067157015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416006`
Commit: `42d05aab87aec2ef53d2b9b55b859fbd4ad95c8b`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- coredns
- coredns.man
- kuma
- kuma-experimental

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- coredns
- coredns.man
- kuma
- kuma-experimental

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- coredns
- coredns.man
- kuma
- kuma-experimental

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- coredns
- coredns.man
- kuma
- kuma-experimental

---

Error logs: `x86_64-darwin`

coredns
<pre>ok      github.com/coredns/coredns/plugin/template      0.934s
ok      github.com/coredns/coredns/plugin/test  0.586s
ok      github.com/coredns/coredns/plugin/timeouts      0.901s
ok      github.com/coredns/coredns/plugin/tls   0.904s
ok      github.com/coredns/coredns/plugin/trace 1.084s
ok      github.com/coredns/coredns/plugin/transfer      0.809s
ok      github.com/coredns/coredns/plugin/tsig  0.881s
ok      github.com/coredns/coredns/plugin/view  0.835s
ok      github.com/coredns/coredns/plugin/whoami        0.853s
ok      github.com/coredns/coredns/request      0.650s
Not executing TestPrometheusImports: faillint not found
--- FAIL: TestQUIC (0.02s)
    quic_test.go:48: Expected no error but got: write udp [::]:50478->127.0.0.1:61228: sendmsg: operation not permitted
--- FAIL: TestQUICProtocolError (0.00s)
    quic_test.go:104: Expected no error but got: write udp [::]:63068->127.0.0.1:50212: sendmsg: operation not permitted
--- FAIL: TestQUICStreamLimits (0.00s)
    quic_test.go:144: Expected no error but got: write udp [::]:50209->127.0.0.1:63797: sendmsg: operation not permitted
FAIL
FAIL    github.com/coredns/coredns/test 13.590s
FAIL</pre>

---

Error logs: `aarch64-darwin`

coredns
<pre>ok      github.com/coredns/coredns/plugin/template      0.260s
ok      github.com/coredns/coredns/plugin/test  0.198s
ok      github.com/coredns/coredns/plugin/timeouts      0.259s
ok      github.com/coredns/coredns/plugin/tls   0.257s
ok      github.com/coredns/coredns/plugin/trace 0.607s
ok      github.com/coredns/coredns/plugin/transfer      0.218s
ok      github.com/coredns/coredns/plugin/tsig  0.217s
ok      github.com/coredns/coredns/plugin/view  0.215s
ok      github.com/coredns/coredns/plugin/whoami        0.216s
ok      github.com/coredns/coredns/request      0.219s
Not executing TestPrometheusImports: faillint not found
--- FAIL: TestQUIC (0.01s)
    quic_test.go:48: Expected no error but got: write udp [::]:63153->127.0.0.1:52419: sendmsg: operation not permitted
--- FAIL: TestQUICProtocolError (0.00s)
    quic_test.go:104: Expected no error but got: write udp [::]:61267->127.0.0.1:61934: sendmsg: operation not permitted
--- FAIL: TestQUICStreamLimits (0.00s)
    quic_test.go:144: Expected no error but got: write udp [::]:64421->127.0.0.1:56562: sendmsg: operation not permitted
FAIL
FAIL    github.com/coredns/coredns/test 10.028s
FAIL</pre>
