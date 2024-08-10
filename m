From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haxe: 4.3.5 -> 4.3.6
Date: Sat, 10 Aug 2024 08:47:46 +0000
Message-ID: <333319.c2280394842@nixpkgs.nixlore.dev>
In-Reply-To: <333319@nixpkgs.nixlore.dev>
References: <333319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333319#issuecomment-2280394842
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 333319` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

9 packages built:

- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

haxePackages.format:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/wq05v8mi6bnvkh36il4rbpqafhy3x5cf-format-3.5.0' from 'daemon'
When evaluating attribute ‘haxePackages.format’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:62:5:
```
   |
62 |     version = "3.5.0";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.heaps:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/2ka71yzhp46vbwwd3m6vh3ifjgr49d03-heaps-1.9.1' from 'daemon'
When evaluating attribute ‘haxePackages.heaps’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:69:5:
```
   |
69 |     version = "1.9.1";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.hlopenal:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/y1in4wl5vfm8a1kv4wb992sqa1cs4rsf-hlopenal-1.5.0' from 'daemon'
When evaluating attribute ‘haxePackages.hlopenal’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:76:5:
```
   |
76 |     version = "1.5.0";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.hlsdl:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/1d4sgibfxk2f82ymsr73ykrn4q0h39qq-hlsdl-1.10.0' from 'daemon'
When evaluating attribute ‘haxePackages.hlsdl’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:83:5:
```
   |
83 |     version = "1.10.0";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.hxcs:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/arcr5qgdfad9ka2igvjr6dsj3bx7rxl2-hxcs-3.4.0' from 'daemon'
When evaluating attribute ‘haxePackages.hxcs’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:112:5:
```
    |
112 |     version = "3.4.0";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.hxjava:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/b75yxv8zlw1hy5ca0cdjzvck1001ibvx-hxjava-3.2.0' from 'daemon'
When evaluating attribute ‘haxePackages.hxjava’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:104:5:
```
    |
104 |     version = "3.2.0";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

haxePackages.hxnodejs_4:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/chhcs4035iryy3m2hgqpzikm0v8mwdyr-hxnodejs-4.0.9' from 'daemon'
When evaluating attribute ‘haxePackages.hxnodejs_4’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:120:5:
```
    |
120 |     version = "4.0.9";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

hxcpp:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/iq1jlanv50q2ai4jlf2vx4jii1c80d2v-hxcpp-4.1.15' from 'daemon'
When evaluating attribute ‘hxcpp’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/top-level/haxe-packages.nix:28:7:
```
   |
28 |       name = "${libname}-${version}";
   |       ^
```
Near pkgs/top-level/haxe-packages.nix:90:5:
```
   |
90 |     version = "4.1.15";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:51:7:
```
   |
51 |       meta = {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
