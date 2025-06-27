From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-bench: 0.10.7 -> 0.11.1
Date: Fri, 27 Jun 2025 15:33:29 +0000
Message-ID: <420561.c3013475267@nixpkgs.nixlore.dev>
In-Reply-To: <420561@nixpkgs.nixlore.dev>
References: <420561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420561#issuecomment-3013475267
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420561`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15929886655

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- kube-bench

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- kube-bench

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kube-bench

---

Error logs: `x86_64-darwin`

kube-bench
<pre>[INFO] [INFO] [PASS] == Remediations etcd ==
== Summary etcd ==
[INFO] [INFO] [PASS] == Summary etcd ==
[INFO] [INFO] [WARN] == Remediations controlplane ==
== Summary controlplane ==
[INFO] [INFO] [PASS] == Remediations master ==
== Summary master ==
[INFO] [INFO] [PASS] == Summary etcd ==
[INFO] [INFO] [WARN] == Remediations controlplane ==
== Summary controlplane ==
[INFO] [INFO] [PASS] == Remediations master ==
== Summary master ==
== Summary total ==
--- FAIL: TestGetWebData (0.00s)
    --- FAIL: TestGetWebData/0 (0.00s)
        kubernetes_version_test.go:112: unexpected error: Get "http://127.0.0.1:49222": dial tcp 127.0.0.1:49222: connect: operation not permitted
        kubernetes_version_test.go:116: missing data
FAIL
FAIL	github.com/aquasecurity/kube-bench/cmd	10.112s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kube-bench
