From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-netapp: 16.0.0 -> 19.1.0
Date: Sun, 25 Oct 2026 15:29:40 +0000
Message-ID: <518565.c6399535252@nixpkgs.nixlore.dev>
In-Reply-To: <518565@nixpkgs.nixlore.dev>
References: <518565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518565#issuecomment-6399535252
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025152940.xz1rr_h8DeJ2sj4kRLdeAL7qRBAZSOeG7Pw0wCsYG2s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518565`
Commit: [`a380423bb6c01c4e21588f205c0634c5565cec14`](https://github.com/NixOS/nixpkgs/commit/a380423bb6c01c4e21588f205c0634c5565cec14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a380423bb6c01c4e21588f205c0634c5565cec14..pull/518565/head))
Merge: [`cfc0faa212020fb36497ba8fec2d7fc77479e8ed`](https://github.com/NixOS/nixpkgs/commit/cfc0faa212020fb36497ba8fec2d7fc77479e8ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40206731068/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nsqim5aaflaswax8cdj12vpl06lvjpva-python3.14-azure-mgmt-netapp-17.1.0 \
  /nix/store/pi213wiy9qlw96hd918bs8gp4h5y72sx-python3.14-azure-mgmt-netapp-17.1.0-dist \
  /nix/store/h1lq5lcgdhdl0ihiwvsc8ssxmlhhs6j2-python3.13-azure-mgmt-netapp-17.1.0-dist \
  /nix/store/c1xn23923i2j7kfgs6512xqb5g0apmbx-python3.13-azure-mgmt-netapp-17.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33vzyys2cr8jnkbi9019sbq2mnv9a6fy-python3.13-azure-mgmt-netapp-17.1.0 \
  /nix/store/24vkghn8hysncp2msym98qarmzbn3kar-python3.14-azure-mgmt-netapp-17.1.0-dist \
  /nix/store/05zxrx4lgyydlad5w8vzh93fxxa8mv4k-python3.13-azure-mgmt-netapp-17.1.0-dist \
  /nix/store/iaccq16vdahfljd78xnppcx20gq14z3i-python3.14-azure-mgmt-netapp-17.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xgwnx7dp16f4167frpk3950q4s6kxb2-python3.13-azure-mgmt-netapp-17.1.0 \
  /nix/store/pk4bgdkdark9l5lyw5sdkcnwqj2g0hpv-python3.14-azure-mgmt-netapp-17.1.0 \
  /nix/store/kwszqv3z5fa1xnqp0i3ip9np71scl78d-python3.14-azure-mgmt-netapp-17.1.0-dist \
  /nix/store/g9yr7rf6xsd4q5wanghd2bn7c0imlyp7-python3.13-azure-mgmt-netapp-17.1.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-cli
- azure-mcp
- aks-mcp-server
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-mcp
- azure-cli
- aks-mcp-server

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-netapp
- python314Packages.azure-mgmt-netapp
