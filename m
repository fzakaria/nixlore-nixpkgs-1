From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.2.1 -> 1.3.1
Date: Fri, 23 May 2025 21:41:24 +0000
Message-ID: <410196.c2905875320@nixpkgs.nixlore.dev>
In-Reply-To: <410196@nixpkgs.nixlore.dev>
References: <410196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410196#issuecomment-2905875320
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, thank you! Your way is much better.

---

Now only fails to build on x86_64-darwin.

## `nixpkgs-review` result for [#410196](https://github.com/NixOS/nixpkgs/pull/410196)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410196`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15219618229

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410196-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/syyy2vms56pyw5dqq5k76nd14z0sxmzw-superfile-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410196-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w3nprrkqp40s2igzv6vx6j83sa699ybf-superfile-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410196-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lj67msd4h8v47cr6idvqrpwd98qv2ri5-superfile-1.3.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- superfile

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- superfile

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- superfile

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- superfile
