From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rs: fix build with gcc14, modernize
Date: Sun, 30 Mar 2025 19:19:17 +0000
Message-ID: <394676.c2764706251@nixpkgs.nixlore.dev>
In-Reply-To: <394676@nixpkgs.nixlore.dev>
References: <394676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394676#issuecomment-2764706251
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394676`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14159149807

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394676-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/r9wg7j7mr12jh61hhip75087irivbg32-rs-20200313
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394676-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/08afq9w7ylq1bap933jax6c9wky1p7hj-rs-20200313
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394676-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/148a0hai56bnjhnlsdfr2347whiyzgsk-rs-20200313
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394676-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/09p30zw8yfy3myfh1bjzipn6b6wj9782-rs-20200313
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rs

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rs

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rs
