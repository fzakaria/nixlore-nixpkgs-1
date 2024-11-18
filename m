From: "jpalharini" <jpalharini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: corretto17
Date: Mon, 18 Nov 2024 14:03:28 +0000
Message-ID: <356964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356964
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build *corretto-17.0.12.7.1*

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/llfwh2qnfbf010rflc26abnpzvaz0ffs-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/881pcwinv35z9f6c5max2m7il0sxvg3n-fix-java-home-jdk10.patch
patching file src/hotspot/os/linux/os_linux.cpp
Hunk #1 succeeded at 2645 with fuzz 2 (offset 375 lines).
applying patch /nix/store/3zfcang88j3y15viz1b4c83dwxpl9ps6-read-truststore-from-env-jdk10.patch
patching file src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java
Hunk #1 succeeded at 69 (offset -2 lines).
Hunk #2 succeeded at 132 (offset -1 lines).
Hunk #3 succeeded at 145 (offset -1 lines).
applying patch /nix/store/08307j5x1ip16s0b0nik01i77pz6zch1-currency-date-range-jdk10.patch
patching file make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
Hunk #1 succeeded at 312 (offset 31 lines).
applying patch /nix/store/5kqw0l5s940vbp7gxz59vk9fad25v3wr-increase-javadoc-heap-jdk13.patch
patching file make/Docs.gmk
Hunk #1 succeeded at 274 (offset -3 lines).
applying patch /nix/store/5izfn84pl9bcja2h5gavl7pd9dx5izss-ignore-LegalNoticeFilePlugin-jdk17.patch
patching file src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
applying patch /nix/store/zhmhl5lwxi2c1c5kryh3g2kc0kib5gdk-fix-library-path-jdk17.patch
patching file src/hotspot/os/linux/os_linux.cpp
Hunk #1 succeeded at 416 with fuzz 1.
Hunk #3 FAILED at 472.
1 out of 3 hunks FAILED -- saving rejects to file src/hotspot/os/linux/os_linux.cpp.rej
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11pre703931.4aa36568d413`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/home/jpalharini/.nix-defexpr/channels/nixpkgs`

## Notify maintainers

@rollf - feel free to request any additional details. I'm a bit of a newbie so I'm not entirely sure what info is helpful.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356964
