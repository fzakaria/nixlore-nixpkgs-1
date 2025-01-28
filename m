From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openusd: 24.08 -> 24.11
Date: Tue, 28 Jan 2025 13:03:23 +0000
Message-ID: <376119.c2618943025@nixpkgs.nixlore.dev>
In-Reply-To: <376119@nixpkgs.nixlore.dev>
References: <376119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376119#issuecomment-2618943025
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

  3 packages failed to build and are new build failures:

- openusd: log was empty
- python312Packages.openusd: log was empty
- python313Packages.openusd: log was empty

:white_check_mark: 6 packages built:

- blender
- blender-hip
- blendfarm
- openusd
- python312Packages.openusd
- python313Packages.openusd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

blender-hip:

warning: EvalError
Cannot evaluate attribute ‘blender-hip’ in ‘/nix/store/mb1zw1dq1g8pbhh74i3803ngxn352sbc-nixpkgs’.

blender:

warning: EvalError
Cannot evaluate attribute ‘blender’ in ‘/nix/store/mb1zw1dq1g8pbhh74i3803ngxn352sbc-nixpkgs’.

blendfarm:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/by-name/bl/blendfarm/package.nix:5:3:
```
  |
5 |   fetchpatch,
  |   ^
```
