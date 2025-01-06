From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete `TARGET_OS_*` workarounds (again)
Date: Mon, 06 Jan 2025 15:59:19 +0000
Message-ID: <371476.c2573407883@nixpkgs.nixlore.dev>
In-Reply-To: <371476@nixpkgs.nixlore.dev>
References: <371476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371476#issuecomment-2573407883
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371476`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- adalanche
- thc-hydra

`nray` is marked as Linux only, but it builds even without this flag, which I’m pretty sure only macOS compilers set by default, so… not sure what’s going on there. Maybe just copy‐paste from another derivation? cc @fabaff.
