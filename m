From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: transmission
Date: Thu, 11 Jul 2024 17:58:38 +0000
Message-ID: <326361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326361
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build transmission-4.0.6

### Build log
```
12/58/207 built, 16/331/384 copied (2955.5/7247.4 MiB), 649.3/1591.5 MiB DL] building NetworkManager-for[12/58/207 built, 16/331/384 copied (2955.5/7247.4 MiB), 649.3/1591.5 MiB DL] building NetworkManager-for[1error: builder for '/nix/store/93hhvp9dri4kmi7gd4llkzpxqgnp5c2y-transmission-4.0.6.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from /build/source/libtransmission/port-forwarding-upnp.cc:19:
       > /nix/store/vmzxminj8mwfw81whay2524c4b6w321q-miniupnpc-2.2.8/include/miniupnpc/miniupnpc.h:122:1: note: declared here
       >   122 | UPNP_GetValidIGD(struct UPNPDev * devlist,
       >       | ^~~~~~~~~~~~~~~~
       > make[2]: *** [libtransmission/CMakeFiles/transmission.dir/build.make:566: libtransmission/CMakeFiles/transmission.dir/port-forwarding-upnp.cc.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > [ 33%] Linking CXX static library libgtestall.a
       > [ 33%] Built target gtestall
       > make[1]: *** [CMakeFiles/Makefile2:402: libtransmission/CMakeFiles/transmission.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/93hhvp9dri4kmi7gd4llkzpxqgnp5c2y-transmission-4.0.6.drv'.
```
### Additional context

I am on rev feb2849fdeb70028c70d73b848214b00d324a497, update a couple of minutes ago

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.11 (Vicuna), 24.11.20240622.a71e967`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/yqy82fn77fy3rv7lpwa9m11w3a2nnqg5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326361
