From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 3.12.5 -> 3.12.6
Date: Fri, 30 May 2025 00:07:12 +0000
Message-ID: <412200.c2920851706@nixpkgs.nixlore.dev>
In-Reply-To: <412200@nixpkgs.nixlore.dev>
References: <412200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412200#issuecomment-2920851706
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#412200](https://github.com/NixOS/nixpkgs/pull/412200)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412200`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15335993574

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412200-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d2c0iap0gkfg94zmy7jmxw6hqgnvw5xy-renderer-3.12.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412200-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a2yqv4rcjl745njlxq3dacs4rhvrhygp-renderer-3.12.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412200-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/69rb4kkbqspa5d78p1g2wh4bxyivdjk1-renderer-3.12.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412200-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8ybsm81gb3pjn59zvyf2lk0k6kd967w0-renderer-3.12.6
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- grafana-image-renderer

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- grafana-image-renderer

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafana-image-renderer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafana-image-renderer
