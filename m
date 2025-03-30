From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.40.1->0.41.1
Date: Sun, 30 Mar 2025 19:23:56 +0000
Message-ID: <394677.c2764707926@nixpkgs.nixlore.dev>
In-Reply-To: <394677@nixpkgs.nixlore.dev>
References: <394677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394677#issuecomment-2764707926
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394677`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/14159155057

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394677-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/c3bb78zij7izka2rm419k4q9xj7vq5xh-kitty-0.41.0 \
  /nix/store/13z88lm5p8hy2d11z6klv1qsq2rvmj4g-kitty-0.41.0-kitten \
  /nix/store/lri7am4bsgbjdbx6ypv8qakhj6ka14yj-kitty-0.41.0-shell_integration \
  /nix/store/1jjsj14z1gkrg0dnj99fq7iqni41vmx5-kitty-0.41.0-terminfo
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394677-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/h4xw6za6ss7jinllm2hnsnpsb0c1xz1r-kitty-0.41.0 \
  /nix/store/jlx1zjskqcbfazqwgfxnp9rxvj76mf99-kitty-0.41.0-kitten \
  /nix/store/wg7i51y7a68zbbd2gcf36vliwqy36rq7-kitty-0.41.0-shell_integration \
  /nix/store/j0v1fxbcqjk93sy39ys9bmyb8r6mx0qj-kitty-0.41.0-terminfo
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
