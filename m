From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.175.0 -> 0.177.3
Date: Sat, 12 Dec 2026 01:54:39 +0000
Message-ID: <600896.c7641756143@nixpkgs.nixlore.dev>
In-Reply-To: <600896@nixpkgs.nixlore.dev>
References: <600896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600896#issuecomment-7641756143
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015439.tnd53QNk9lb2MUOQrM_zNsKiBY84hhPTR3o1zLuzWtc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600896 --tests`
Commit: `f898d89e3cd89ef866d6b972e9578f244e2deebc`

---
### `x86_64-linux`

  ✅ 3 tests built:

- codex-acp.tests.e2e
- codex.tests.app-server-daemon
- codex.tests.voice-runtime

  ✅ 4 packages built:

- codex
- codex-acp
- chatgpt
- t3code

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- codex.tests.app-server-daemon

  ❌ 1 package failed to build:

- codex-acp.tests.e2e

  ✅ 1 test built:

- codex.tests.voice-runtime

  ✅ 3 packages built:

- codex
- codex-acp
- t3code

---

codex-acp.tests.e2e
<pre>https://attic.home.arpa/default/qhjjh9mkdn4gni0phhiswafc5rhs9h6x.narinfo
https://cache.ihar.dev/github/qhjjh9mkdn4gni0phhiswafc5rhs9h6x.narinfo
https://cache.nixos.org/qhjjh9mkdn4gni0phhiswafc5rhs9h6x.narinfo
[SYSTEM_ERROR] [APP-SERVER EXIT] The Codex app-server exited with code 1: {&quot;generation&quot;:1,&quot;pid&quot;:85930,&quot;code&quot;:1,&quot;signal&quot;:null,&quot;uptimeMs&quot;:121,&quot;intentional&quot;:false,&quot;likelyOutOfMemory&quot;:false,&quot;stderrTail&quot;:&quot;WARNING: proceeding, even though we could not create PATH aliases: Cannot create Codex helper binaries because CODEX_HOME resolves to \&quot;/nix/var/nix/builds/nix-85918-2811184680/.home/.codex\&quot; under the system temporary directory \&quot;/nix/var/nix/builds/nix-85918-2811184680\&quot;. Set CODEX_HOME to an existing writable directory outside the system temporary directory.\nError: Failed to read config file /etc/codex/config.toml: Operation not permitted (os error 1)\n&quot;}
false</pre>
