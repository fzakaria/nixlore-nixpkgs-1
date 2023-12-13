From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fastfetch on x86_64-darwin
Date: Wed, 13 Dec 2023 10:47:42 +0000
Message-ID: <273947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273947
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build fastfetch

### Build log

log: https://fars.ee/qvz7
```
error: builder for '/nix/store/5vanxp0vklzkq6lh1949h8d0jxz3ild4-fastfetch-2.3.4.drv' failed with exit code 2;
       last 10 log lines:
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > 8 errors generated.
       > make[2]: *** [CMakeFiles/libfastfetch.dir/build.make:1700: CMakeFiles/libfastfetch.dir/src/detection/brightness/brightness_apple.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > 20 errors generated.
       > make[2]: *** [CMakeFiles/libfastfetch.dir/build.make:1756: CMakeFiles/libfastfetch.dir/src/detection/cursor/cursor_apple.m.o] Error 1
       > 20 errors generated.
       > make[2]: *** [CMakeFiles/libfastfetch.dir/build.make:1672: CMakeFiles/libfastfetch.dir/src/detection/bluetooth/bluetooth_apple.m.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/libfastfetch.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/5vanxp0vklzkq6lh1949h8d0jxz3ild4-fastfetch-2.3.4.drv'.
```
### Additional context

related: https://github.com/NixOS/nixpkgs/pull/272289#issuecomment-1847007239

### Notify maintainers

@gerg-l @khaneliman @federicoschonborn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
guanranwang@Plato ~> nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/guanranwang/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273947
