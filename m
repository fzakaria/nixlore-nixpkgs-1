From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcs50: remove dangling symlink
Date: Sat, 31 May 2025 03:25:02 +0000
Message-ID: <412561.c2924120111@nixpkgs.nixlore.dev>
In-Reply-To: <412561@nixpkgs.nixlore.dev>
References: <412561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412561#issuecomment-2924120111
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412561`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15359600362

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412561-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wj5f8pya1lf7sz2i5rg20hiy9s7y7mp4-libcs50-11.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412561-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xnc9qg2h5n0k49s9dyz7zn9j3sljk54g-libcs50-11.0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412561-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wcwfr87gb09pbcrliyzd6b06wsy1ac7r-libcs50-11.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412561-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d7wswrrzk5glzrkgyaxlpaa76fa83s2w-libcs50-11.0.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- libcs50

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- libcs50

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libcs50

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libcs50
