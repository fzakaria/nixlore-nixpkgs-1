From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: bump electron and pnpm version with adjusted updateScript
Date: Sat, 17 May 2025 14:32:13 +0000
Message-ID: <407982.c2888429972@nixpkgs.nixlore.dev>
In-Reply-To: <407982@nixpkgs.nixlore.dev>
References: <407982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407982#issuecomment-2888429972
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intentionally omitted `nixpkgs-review` result on `aarch64-linux`.

When I run `nixpkgs-review` for pnpm packages on Linux GHA runners, it shows hash mismatch errors even though `nix build` succeeds. This is the same issue described in [another PR](https://github.com/NixOS/nixpkgs/pull/361460/files#r1896540669).

Therefore, I only included the results from my NixOS machine and the Darwin GHA runners.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407982`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop
