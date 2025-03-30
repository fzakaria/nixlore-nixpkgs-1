From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offrss: unbreak GCC 14, modernize
Date: Sun, 30 Mar 2025 18:58:16 +0000
Message-ID: <394690.c2764698481@nixpkgs.nixlore.dev>
In-Reply-To: <394690@nixpkgs.nixlore.dev>
References: <394690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394690#issuecomment-2764698481
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394690`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14158990015

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394690-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lngry9b5p0jaj9pl7v5fgsgpas0v3b3j-offrss-1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394690-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y4n8zkrd5if8hy7d2ipvj0lkf07z5gan-offrss-1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- offrss

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- offrss
