From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wt: 4.14.4 -> 4.15.1
Date: Fri, 30 Oct 2026 06:00:48 +0000
Message-ID: <580094.c6516134361@nixpkgs.nixlore.dev>
In-Reply-To: <580094@nixpkgs.nixlore.dev>
References: <580094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580094#issuecomment-6516134361
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030060048.RyB369FtgaEY7JCPThDtKeSQLGRbJMEi715aOZrW-i4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580094`
Commit: [`d50ea65d0fee570cdcdc692fb6b22e2050b989ae`](https://github.com/NixOS/nixpkgs/commit/d50ea65d0fee570cdcdc692fb6b22e2050b989ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d50ea65d0fee570cdcdc692fb6b22e2050b989ae..pull/580094/head))
Merge: [`1cecc035ef8e2304506df2503ee21504fa4beec1`](https://github.com/NixOS/nixpkgs/commit/1cecc035ef8e2304506df2503ee21504fa4beec1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41009099010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwcri8y4mhr9nijc6gscdhlsw3rdz2qc-wt-4.15.0 \
  /nix/store/a36a9nii6fj4ilcipafc9k0h726153qg-lms-3.81.0 \
  /nix/store/lg7q51m47a5n08xnx58qdi66kzr0qkj1-fileshelter-6.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwg356cs8mywjkq0fcjp9pv80jal1x3g-lms-3.81.0 \
  /nix/store/pdg5ddxwhngy64rczb2qn7q4bdydhm04-wt-4.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- wt (wt4)
- fileshelter
- lms

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- wt (wt4)
- lms
