From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamin: unbreak on GCC 14, modernize
Date: Sun, 30 Mar 2025 18:58:03 +0000
Message-ID: <394693.c2764698423@nixpkgs.nixlore.dev>
In-Reply-To: <394693@nixpkgs.nixlore.dev>
References: <394693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394693#issuecomment-2764698423
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394693`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14158990845

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394693-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9bdlv0iai5p9mriv7gmsnyyp3yckcymi-jamin-0.95.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394693-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/b7pbsk8q8mp1rizz5vm4sfwqkdm91351-jamin-0.95.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jamin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jamin
