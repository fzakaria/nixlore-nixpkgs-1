From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamrs-pro: 2.39.0 -> 2.40.0
Date: Sun, 22 Jun 2025 15:45:29 +0000
Message-ID: <418914.c2994284692@nixpkgs.nixlore.dev>
In-Reply-To: <418914@nixpkgs.nixlore.dev>
References: <418914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418914#issuecomment-2994284692
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418914`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15808236998

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418914-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zynaagcsxzs2kkcivbial92r6d01h6f9-hamrs-pro-2.40.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418914-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f2m0v4kxvapxrgqqz1gvvx4vnp8k556l-hamrs-pro-2.40.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418914-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6sacm7sjm6i7x1lwkby8m2yl51l0zfzg-hamrs-pro-2.40.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418914-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cdpiwfh390amkg32c5q4pj128fn4yll5-hamrs-pro-2.40.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hamrs-pro
