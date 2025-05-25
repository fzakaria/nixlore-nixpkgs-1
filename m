From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.2.1 -> 1.3.1
Date: Sun, 25 May 2025 19:13:11 +0000
Message-ID: <410196.c2908023986@nixpkgs.nixlore.dev>
In-Reply-To: <410196@nixpkgs.nixlore.dev>
References: <410196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410196#issuecomment-2908023986
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410196`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15241086181

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410196-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9knwn2b8n5brr920cw46lbmkc1dcaw0y-superfile-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410196-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wgxz1n9b1l4c9whwq1rcdln4p3an4w1i-superfile-1.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410196-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h1vhy3xwpyvac5zn46wr30mfdarkhn33-superfile-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410196-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dwc2g8imfqiwhrwij530kfz03v62x7y0-superfile-1.3.1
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

  :white_check_mark: 1 package built:

- superfile

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- superfile
