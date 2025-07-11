From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobetween: 0.8.0 -> 0.8.1
Date: Fri, 11 Jul 2025 14:30:55 +0000
Message-ID: <424327.c3062561489@nixpkgs.nixlore.dev>
In-Reply-To: <424327@nixpkgs.nixlore.dev>
References: <424327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424327#issuecomment-3062561489
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424327`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16221985980

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gobetween

---

Error logs: `x86_64-linux`

gobetween
<pre>golang.org/x/crypto/acme/autocert
github.com/burntsushi/toml
github.com/prometheus/client_golang/prometheus
internal/profile
github.com/yyyar/gobetween/utils/codec
text/tabwriter
runtime/trace
github.com/spf13/pflag
runtime/pprof
net/http/pprof
github.com/prometheus/client_golang/prometheus/promhttp
github.com/spf13/cobra
github.com/yyyar/gobetween/utils/profiler
github.com/yyyar/gobetween/utils/pidfile
github.com/yyyar/gobetween/metrics
github.com/yyyar/gobetween/cmd
github.com/yyyar/gobetween/stats
github.com/eric-lindau/udpfacade/layers
github.com/eric-lindau/udpfacade
make: *** [Makefile:32: build] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gobetween

---

Error logs: `aarch64-linux`

gobetween
<pre>golang.org/x/crypto/acme/autocert
github.com/prometheus/client_golang/prometheus
github.com/burntsushi/toml
github.com/yyyar/gobetween/utils/codec
internal/profile
text/tabwriter
github.com/prometheus/client_golang/prometheus/promhttp
runtime/pprof
runtime/trace
github.com/spf13/pflag
github.com/yyyar/gobetween/metrics
net/http/pprof
github.com/yyyar/gobetween/stats
github.com/yyyar/gobetween/utils/pidfile
github.com/yyyar/gobetween/utils/profiler
github.com/spf13/cobra
github.com/yyyar/gobetween/cmd
github.com/eric-lindau/udpfacade/layers
github.com/eric-lindau/udpfacade
make: *** [Makefile:32: build] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gobetween

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gobetween
