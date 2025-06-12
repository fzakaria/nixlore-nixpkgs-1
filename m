From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] coredns: 1.11.3 -> 1.12.2
Date: Thu, 12 Jun 2025 07:38:16 +0000
Message-ID: <416006.c2965481435@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006#issuecomment-2965481435
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416006`
Commit: `04f595e2c2797d2e5620bca6162c1ae3330fa0fe`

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
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/0rw6ba1fc4q88h5v9f97918yyi8an4zn-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
# github.com/coredns/coredns
link: duplicated definition of symbol dlopen, from github.com/ebitengine/purego and github.com/ebitengine/purego</pre>

---

Error logs: `aarch64-darwin`

coredns
<pre>ok      github.com/coredns/coredns/plugin/template      0.222s
ok      github.com/coredns/coredns/plugin/test  0.174s
ok      github.com/coredns/coredns/plugin/timeouts      0.214s
ok      github.com/coredns/coredns/plugin/tls   0.215s
ok      github.com/coredns/coredns/plugin/trace 0.277s
ok      github.com/coredns/coredns/plugin/transfer      0.220s
ok      github.com/coredns/coredns/plugin/tsig  0.216s
ok      github.com/coredns/coredns/plugin/view  0.219s
ok      github.com/coredns/coredns/plugin/whoami        0.215s
ok      github.com/coredns/coredns/request      0.213s
Not executing TestPrometheusImports: faillint not found
--- FAIL: TestQUIC (0.01s)
    quic_test.go:48: Expected no error but got: write udp [::]:64159->127.0.0.1:49980: sendmsg: operation not permitted
--- FAIL: TestQUICProtocolError (0.00s)
    quic_test.go:104: Expected no error but got: write udp [::]:51959->127.0.0.1:53324: sendmsg: operation not permitted
--- FAIL: TestQUICStreamLimits (0.00s)
    quic_test.go:144: Expected no error but got: write udp [::]:53805->127.0.0.1:55376: sendmsg: operation not permitted
FAIL
FAIL    github.com/coredns/coredns/test 9.624s
FAIL</pre>
