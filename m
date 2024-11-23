From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Sat, 23 Nov 2024 06:37:12 +0000
Message-ID: <357463.c2495367894@nixpkgs.nixlore.dev>
In-Reply-To: <357463@nixpkgs.nixlore.dev>
References: <357463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357463#issuecomment-2495367894
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This cannot build on 24.11 : 

```
FAILED (failures=1, skipped=9)
error: builder for '/nix/store/mgsk1frvd11rkj9y663c10jv8jgxgc74-calibre-7.20.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/i3vb88k367jdxl59n03ghr6v939gwnma-calibre-7.20.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/92prnd9wn11q2xpqd1spawwizja278z4-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l5fqwkvsx10lhnys5zyxgxqjf64czqib-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3l0y1kkqh8d87mgg94qqz9jhy5r9vgiq-nixos-system-nixos-24.11beta708443.057f63b6dc1a.drv' failed to build
```
