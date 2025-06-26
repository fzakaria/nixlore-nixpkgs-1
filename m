From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: link app binary to bin on darwin
Date: Thu, 26 Jun 2025 04:39:44 +0000
Message-ID: <420103.c3007026386@nixpkgs.nixlore.dev>
In-Reply-To: <420103@nixpkgs.nixlore.dev>
References: <420103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420103#issuecomment-3007026386
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420103`

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15892796858

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420103-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/0z2xz2r03l11vl15974raql4y0c96fwk-wireshark-qt-4.4.7 \
  /nix/store/5zxr07q0031ghxwky2dgggv8bchp7phh-wireshark-qt-4.4.7-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420103-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/bip2f6w4ccv0x35ww6yh7n3zsdjp2ny8-wireshark-qt-4.4.7 \
  /nix/store/r3rvqyyrkzj2k2i8b5dc0rhi7kxz3jhp-wireshark-qt-4.4.7-dev
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
