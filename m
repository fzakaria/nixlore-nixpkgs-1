From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Mon, 21 Jul 2025 10:27:04 +0000
Message-ID: <415996.c3096081262@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-3096081262
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `openscad-unstable` is not actually broken on aarch64-darwin. The failure seems to be caused by the sandbox.
```console
error: derivation '/nix/store/virjklqrzpx1zj7wadadhpg0nxw773cm-openscad-unstable-2025-06-04.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415996`

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/16416191683

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- manifold
- openscad-unstable
