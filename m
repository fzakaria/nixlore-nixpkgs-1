From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-sessionx: 0-unstable-2024-09-22 -> 0-unstable-2025-01-07
Date: Sun, 22 Jun 2025 22:39:32 +0000
Message-ID: <415643.c2994496577@nixpkgs.nixlore.dev>
In-Reply-To: <415643@nixpkgs.nixlore.dev>
References: <415643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415643#issuecomment-2994496577
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415643`
Commit: `aba8e578b09cee44661d5ab65ea3d4570bb2955b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tmuxPlugins.tmux-sessionx

---

Error logs: `x86_64-linux`

tmuxPlugins.tmux-sessionx
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kd1z9c9x1h3yi8r12qj2a5jq45yalwfi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation tmuxplugin-sessionx-0-unstable-2025-01-07: ERROR: pattern /tmux-sessionx/scripts/reload_sessions.sh doesn't match anything in file 'scripts/sessionx.sh'</pre>
