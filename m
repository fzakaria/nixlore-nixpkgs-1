From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro-mame-unstable-2024-04-01
Date: Sun, 07 Apr 2024 13:39:21 +0000
Message-ID: <302349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302349
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build libretro-mame-unstable-2024-04-01

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/fb3piilq3skzyxyy4immxlvs39r54qz5-source.drv':
         specified: sha256-P5Hunw1o0C29/YsOu7tmR/oY2sbL2qTmY6RoJ56bTzI=
            got:    sha256-YlnW5v8Slz/w/AHwWzJ7ZszFic/W0wth2nOZVOD7yxs=
error: 1 dependencies of derivation '/nix/store/h6nf0hmdm8x7ag6prpcc67jhqmmcrkqk-libretro-mame-unstable-2024-04-01.drv' failed to build

```
### Additional context

Comment called out incorrect hash in the PR after merged.
https://github.com/NixOS/nixpkgs/pull/301720

### Notify maintainers
@matthewbauer @kolbycrouch

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302349
