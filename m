From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] step-ca: 0.28.3 -> 0.28.4
Date: Sat, 26 Jul 2025 18:06:24 +0000
Message-ID: <425182.c3122191083@nixpkgs.nixlore.dev>
In-Reply-To: <425182@nixpkgs.nixlore.dev>
References: <425182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425182#issuecomment-3122191083
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425182`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16542381950

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- step-ca

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- step-ca

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- step-ca

---

Error logs: `x86_64-darwin`

step-ca
<pre>ok  	github.com/smallstep/certificates/api	4.490s
ok  	github.com/smallstep/certificates/api/log	0.430s
ok  	github.com/smallstep/certificates/api/read	0.658s
ok  	github.com/smallstep/certificates/api/render	0.467s
ok  	github.com/smallstep/certificates/authority	2.935s
ok  	github.com/smallstep/certificates/authority/admin/api	1.541s
ok  	github.com/smallstep/certificates/authority/admin/db/nosql	1.163s
ok  	github.com/smallstep/certificates/authority/config	1.018s
ok  	github.com/smallstep/certificates/authority/internal/constraints	0.632s
ok  	github.com/smallstep/certificates/authority/policy	0.752s
ok  	github.com/smallstep/certificates/authority/poolhttp	0.722s
--- FAIL: TestAzure_AuthorizeSign (0.00s)
    azure_test.go:460: error 'error getting azure environment: error getting azure instance environment, are you in a Azure VM?: Get "http://127.0.0.1:49344/metadata/instance/compute/azEnvironment?api-version=2021-02-01&format=text": dial tcp 127.0.0.1:49344: connect: operation not permitted' not expected
2025/07/26 18:05:51 http: TLS handshake error from 127.0.0.1:49355: remote error: tls: bad certificate
2025/07/26 18:05:56 http: TLS handshake error from 127.0.0.1:49366: remote error: tls: bad certificate
2025/07/26 18:06:01 http: TLS handshake error from 127.0.0.1:49432: remote error: tls: bad certificate
2025/07/26 18:06:02 http: TLS handshake error from 127.0.0.1:49433: remote error: tls: bad certificate
FAIL
FAIL	github.com/smallstep/certificates/authority/provisioner	26.862s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- step-ca

---

Error logs: `aarch64-darwin`

step-ca
<pre>ok  	github.com/smallstep/certificates/api/log	0.011s
ok  	github.com/smallstep/certificates/api/read	0.013s
ok  	github.com/smallstep/certificates/api/render	0.008s
ok  	github.com/smallstep/certificates/authority	0.467s
ok  	github.com/smallstep/certificates/authority/admin/api	0.031s
ok  	github.com/smallstep/certificates/authority/admin/db/nosql	0.021s
ok  	github.com/smallstep/certificates/authority/config	0.016s
ok  	github.com/smallstep/certificates/authority/internal/constraints	0.016s
ok  	github.com/smallstep/certificates/authority/policy	0.014s
ok  	github.com/smallstep/certificates/authority/poolhttp	0.046s
--- FAIL: TestGCP_Init (0.00s)
    --- FAIL: TestGCP_Init/ok (0.00s)
        gcp_test.go:214: GCP.Init() error = failed to connect to http://127.0.0.1:49341: Get "http://127.0.0.1:49341": dial tcp 127.0.0.1:49341: connect: operation not permitted, wantErr false
2025/07/26 18:00:01 http: TLS handshake error from 127.0.0.1:49346: read tcp 127.0.0.1:49344->127.0.0.1:49346: use of closed network connection
2025/07/26 18:00:06 http: TLS handshake error from 127.0.0.1:49357: remote error: tls: bad certificate
2025/07/26 18:00:10 http: TLS handshake error from 127.0.0.1:49423: remote error: tls: bad certificate
2025/07/26 18:00:11 http: TLS handshake error from 127.0.0.1:49424: remote error: tls: bad certificate
FAIL
FAIL	github.com/smallstep/certificates/authority/provisioner	13.476s
FAIL</pre>
