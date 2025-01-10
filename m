From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.5 -> 0.3.6
Date: Fri, 10 Jan 2025 21:11:41 +0000
Message-ID: <372738.c2584215702@nixpkgs.nixlore.dev>
In-Reply-To: <372738@nixpkgs.nixlore.dev>
References: <372738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372738#issuecomment-2584215702
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372738`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- lmstudio

---

I'm kinda puzzled, that's not from this change, obviously:
```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jxpdx1rhwxnhxry1gqlg3cqxny08jv1v-LM-Studio-0.3.6-8-arm64.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/jxpdx1rhwxnhxry1gqlg3cqxny08jv1v-LM-Studio-0.3.6-8-arm64.dmg

```
