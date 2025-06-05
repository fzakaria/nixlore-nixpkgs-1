From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwc: fix build with gcc14
Date: Thu, 05 Jun 2025 00:21:37 +0000
Message-ID: <414093.c2942166104@nixpkgs.nixlore.dev>
In-Reply-To: <414093@nixpkgs.nixlore.dev>
References: <414093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414093#issuecomment-2942166104
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414093`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15455421557

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414093-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ryyxwwaq6ah3sqzwdip4ay2rq1yvp6bc-gwc-0.22-06
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414093-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gvx5s3q0wsp90dy8jwgfz51frvbm7vd3-gwc-0.22-06
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gwc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gwc
