From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.x265
Date: Fri, 26 Jul 2024 15:40:09 +0000
Message-ID: <330202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330202
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsLLVM.x265`

### Build log
```
make[2]: *** [CMakeFiles/x265-shared.dir/build.make:90: ipfilter8.S.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:227: CMakeFiles/x265-shared.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
<instantiation>:2:9: error: unknown directive
        .endfunc
        ^
<instantiation>:32:1: note: while in macro instantiation
endfunc
^
/build/x265_3.5/source/common/aarch64/ipfilter8.S:412:1: note: while in macro instantiation
LUMA_HPS 64 32
^
<instantiation>:11:9: error: unknown directive
        .func x265_interp_8tap_horiz_ps_64x48_neon
        ^
<instantiation>:1:1: note: while in macro instantiation
function x265_interp_8tap_horiz_ps_64x48_neon
^
/build/x265_3.5/source/common/aarch64/ipfilter8.S:413:1: note: while in macro instantiation
LUMA_HPS 64 48
^
<instantiation>:2:9: error: unknown directive
        .endfunc
        ^
<instantiation>:32:1: note: while in macro instantiation
endfunc
^
/build/x265_3.5/source/common/aarch64/ipfilter8.S:413:1: note: while in macro instantiation
LUMA_HPS 64 48
^
<instantiation>:11:9: error: unknown directive
        .func x265_interp_8tap_horiz_ps_64x64_neon
        ^
<instantiation>:1:1: note: while in macro instantiation
function x265_interp_8tap_horiz_ps_64x64_neon
^
/build/x265_3.5/source/common/aarch64/ipfilter8.S:414:1: note: while in macro instantiation
LUMA_HPS 64 64
^
<instantiation>:2:9: error: unknown directive
        .endfunc
        ^
<instantiation>:32:1: note: while in macro instantiation
endfunc
^
/build/x265_3.5/source/common/aarch64/ipfilter8.S:414:1: note: while in macro instantiation
LUMA_HPS 64 64
^
make[2]: *** [CMakeFiles/x265-static.dir/build.make:90: ipfilter8.S.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:147: CMakeFiles/x265-static.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@codyopel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/330202
