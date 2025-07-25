From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.16.1 -> 3.16.2
Date: Fri, 25 Jul 2025 10:51:16 +0000
Message-ID: <423240.c3117333332@nixpkgs.nixlore.dev>
In-Reply-To: <423240@nixpkgs.nixlore.dev>
References: <423240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423240#issuecomment-3117333332
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423240`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16520129673

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `x86_64-darwin`

mieru
<pre>Building subPackage ./pkg/version
Building subPackage ./pkg/version/updater
Building subPackage ./pkg/version/updater/updaterpb
Building subPackage ./test/cmd/exampleapiclient
Building subPackage ./test/cmd/httpserver
Building subPackage ./test/cmd/sockshttpclient
Building subPackage ./test/cmd/socksudpclient
Building subPackage ./test/cmd/udpserver
buildPhase completed in 52 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestResolveTCPAddr (0.02s)
    --- FAIL: TestResolveTCPAddr/localhost (0.02s)
        dns_test.go:77: ResolveTCPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
--- FAIL: TestResolveUDPAddr (0.00s)
    --- FAIL: TestResolveUDPAddr/localhost (0.00s)
        dns_test.go:145: ResolveUDPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
FAIL
FAIL	github.com/enfein/mieru/v3/apis/common	0.438s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `aarch64-darwin`

mieru
<pre>Building subPackage ./pkg/testtool
Building subPackage ./pkg/version
Building subPackage ./pkg/version/updater
Building subPackage ./pkg/version/updater/updaterpb
Building subPackage ./test/cmd/exampleapiclient
Building subPackage ./test/cmd/httpserver
Building subPackage ./test/cmd/sockshttpclient
Building subPackage ./test/cmd/socksudpclient
Building subPackage ./test/cmd/udpserver
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestResolveTCPAddr (0.00s)
    --- FAIL: TestResolveTCPAddr/localhost (0.00s)
        dns_test.go:77: ResolveTCPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
--- FAIL: TestResolveUDPAddr (0.00s)
    --- FAIL: TestResolveUDPAddr/localhost (0.00s)
        dns_test.go:145: ResolveUDPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
FAIL
FAIL	github.com/enfein/mieru/v3/apis/common	0.011s
FAIL</pre>
