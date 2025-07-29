From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verso: init at 0-unstable-2025-06-15
Date: Tue, 29 Jul 2025 19:25:12 +0000
Message-ID: <418476.c3133766985@nixpkgs.nixlore.dev>
In-Reply-To: <418476@nixpkgs.nixlore.dev>
References: <418476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418476#issuecomment-3133766985
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418476`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16604110824

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418476-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/bhl84jly6lsbcg3s42bzhh013ph069f7-verso-0-unstable-2025-06-15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418476-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qzr454bvpnqpr321pgibaq7mv1bcqq6l-verso-0-unstable-2025-06-15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418476-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kdv04v4aj0f04i1c3sha3nsc0g66lfbh-verso-0-unstable-2025-06-15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418476-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jb86kg43di6128fk3b62p0nddxiz29sv-verso-0-unstable-2025-06-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- verso

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- verso

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- verso

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- verso
