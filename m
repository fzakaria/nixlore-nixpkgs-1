From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-builder: 0.129.0 -> 0.131.0
Date: Thu, 24 Jul 2025 13:54:13 +0000
Message-ID: <425188.c3113571247@nixpkgs.nixlore.dev>
In-Reply-To: <425188@nixpkgs.nixlore.dev>
References: <425188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425188#issuecomment-3113571247
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425188`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16497732839

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)

  :white_check_mark: 4 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---

Error logs: `x86_64-darwin`

opentelemetry-collector-contrib
<pre>Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x70b
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x70b
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/0q9xfkkrdwrsnhkyg0a28qagn0bqyffq-otelcol-contrib-0.130.1/share/bash-completion/completions/otelcol-contrib.bash' does not exist or has zero size
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x70b</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)

  :white_check_mark: 4 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---

Error logs: `aarch64-darwin`

opentelemetry-collector-contrib
<pre>Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:modernc.org/libc/honnef.co/go/netdb.init.0700 +(0x648)
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x648
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.62.1/honnef.co/go/netdb/netdb.go:700 +0x648

ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/qmbn674cdi47b0i20r14d2np06kjai1h-otelcol-contrib-0.130.1/share/bash-completion/completions/otelcol-contrib.bash' does not exist or has zero size</pre>
