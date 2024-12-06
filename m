From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wireshark-qt
Date: Fri, 06 Dec 2024 13:49:15 +0000
Message-ID: <362416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362416
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build wireshark-qt

## Build log

Build Log
```
building '/nix/store/sqfw6q1cazazc2xwirv0mcl3hnwlk4pl-wireshark-qt-4.4.2.drv'...
error: builder for '/nix/store/sqfw6q1cazazc2xwirv0mcl3hnwlk4pl-wireshark-qt-4.4.2.drv' failed with exit code 1;
       last 25 log lines:
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/codecs/amrnb.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/codecs/l16mono.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/codecs/g711.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/wiretap/usbdump.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/ethercat.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/ipaddr.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/wimax.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/wimaxasncp.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/stats_tree.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/profinet.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/transum.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/gryphon.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/unistim.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/irda.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/wimaxmacphy.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/mate.so: fixing dylib
       > /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-4/epan/opcua.so: fixing dylib
       > checking for references to /private/tmp/nix-build-wireshark-qt-4.4.2.drv-0/ in /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2...
       > gzipping man pages under /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/share/man/
       > patching script interpreter paths in /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2
       > stripping (with command strip and flags -S) in  /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib /nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/bin
       > checking for references to /private/tmp/nix-build-wireshark-qt-4.4.2.drv-0/ in /nix/store/yyz0xw2cq3arfyqbz6fbs5adr5lxl925-wireshark-qt-4.4.2-dev...
       > patching script interpreter paths in /nix/store/yyz0xw2cq3arfyqbz6fbs5adr5lxl925-wireshark-qt-4.4.2-dev
       > stripping (with command strip and flags -S) in  /nix/store/yyz0xw2cq3arfyqbz6fbs5adr5lxl925-wireshark-qt-4.4.2-dev/lib
       > cp: cannot stat '/nix/store/3m9kza54gcj184mxz821a9whcjymvz4g-wireshark-qt-4.4.2/lib/wireshark/plugins/4-2': No such file or directory
       For full logs, run 'nix log /nix/store/sqfw6q1cazazc2xwirv0mcl3hnwlk4pl-wireshark-qt-4.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/s4qygb03zmlmmg3cjxpbda0bbj4mzq81-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gjwam02k09h2w58p18jp78022nppazqg-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ackqaylzda256060llqj3a0h06bjcban-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nnxfppsdqi11s3srjkcx3iryw0imwbi6-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ssczj8qybn7pzqp3dg4zdyzn1xgwd83b-wireshark-qt-4.4.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8yq95h70d9x9njvqcm8mr670dfzlxly8-home-manager-generation.drv' failed to build

```
## Additional context

Looks to be caused by a missed 'cp' statement in pkgs/applications/networking/sniffers/wireshark/default.nix, line 197 where the plugins/4-2 location should be changed to plugins/4-4:
```
postFixup = lib.optionalString isAppBundle ''
--
195 | rm -rf $out/Applications/Wireshark.app/Contents/MacOS/extcap $out/Applications/Wireshark.app/Contents/PlugIns
196 | mkdir -p $out/Applications/Wireshark.app/Contents/PlugIns/wireshark
197 | cp -r $out/lib/wireshark/plugins/4-2 $out/Applications/Wireshark.app/Contents/PlugIns/wireshark/4-2
198 | cp -r $out/lib/wireshark/extcap $out/Applications/Wireshark.app/Contents/MacOS/extcap
```
## Metadata

 nix-shell -p nix-info --run "nix-info -m"
unpacking 'github:NixOS/nixpkgs/566e53c2ad750c84f6d31f9ccb9d00f823165550' into the Git cache...
these 3 paths will be fetched (1.03 MiB download, 8.16 MiB unpacked):
  /nix/store/nhj3wvrskhs8pd9r2kpb628sa2jzzd9q-DarwinTools-1
  /nix/store/i64jwgs0aski86id6ddl5j6s6903wxp7-bash-interactive-5.2p37
  /nix/store/mhv4i4hicidqqqjcpgfb26djbyjg3miw-nix-info
copying path '/nix/store/nhj3wvrskhs8pd9r2kpb628sa2jzzd9q-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/i64jwgs0aski86id6ddl5j6s6903wxp7-bash-interactive-5.2p37' from 'https://cache.nixos.org'...
copying path '/nix/store/mhv4i4hicidqqqjcpgfb26djbyjg3miw-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/fllxpnw3qyqxklla88zka02hv63lq267-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362416
