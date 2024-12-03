From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steam.fontPackages
Date: Tue, 03 Dec 2024 05:48:21 +0000
Message-ID: <361328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361328
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. nh os build --updtate

## Build log

Build Log
```
error:
       … while calling the 'head' builtin
         at /nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       … while evaluating the option `programs.steam.extraPackages':

       … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/programs/steam.nix':

       … while evaluating the option `programs.steam.fontPackages':

       … while evaluating the option `fonts.packages':

       … while evaluating definitions from `/nix/store/15a8q9yz9fi92rshgshlrxybi7p42dhm-source/modules/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: nerdfonts has been separated into individual font packages under the namespace nerd-fonts
┏━ 1 Errors: 
 ⋮ 
┃ 
┃        … while evaluating the option `system.activationScripts.etc.text':
┃ 
┃        … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/system/…
┃ 
┃        … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/system/…
┃ 
┃        … while evaluating the option `environment.etc.dbus-1.source':
┃ 
┃        … while evaluating the option `programs.steam.extraPackages':
┃ 
┃        … while evaluating definitions from `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/nixos/modules/program…
┃ 
┃        … while evaluating the option `programs.steam.fontPackages':
┃ 
┃        … while evaluating the option `fonts.packages':
┃ 
┃        … while evaluating definitions from `/nix/store/15a8q9yz9fi92rshgshlrxybi7p42dhm-source/modules/fonts.nix':
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: nerdfonts has been separated into individual font packages under the namespace nerd-fonts
┣━━━                                                            
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 05:43:24 after 9s
Error: 
   0: Command exited with status Exited(1)
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361328
