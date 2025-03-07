From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certinfo-go: 0.1.40 -> 0.1.42
Date: Fri, 07 Mar 2025 21:38:05 +0000
Message-ID: <388038.c2707508300@nixpkgs.nixlore.dev>
In-Reply-To: <388038@nixpkgs.nixlore.dev>
References: <388038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388038#issuecomment-2707508300
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388038`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13729712634

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388038-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/njmym2d3dpizh0pgjjc5znxl262sdgb6-certinfo-go-0.1.42
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388038-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dla3n0d9w6n2fm56qg6iipng6rpp98zw-certinfo-go-0.1.42
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388038-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qj4zrj663lbb8l5x9lij6dw56j9sp11y-certinfo-go-0.1.42
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388038-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ginpcpxyfrsjkpb164qvc541qpgkfzam-certinfo-go-0.1.42
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- certinfo-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- certinfo-go

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- certinfo-go

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- certinfo-go
