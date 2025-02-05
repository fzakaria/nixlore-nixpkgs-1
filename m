From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] androidenv: platforms: 35 -> 36; sources: 35 -> 36; build-tools: 35.0.1 -> 36.0.0; cmdline-tools: 17.0 -> 19.0; skiaparser: 6 -> 7; cmake: 3.31.5 -> 3.31.6; emulator: 35.4.8 -> 35.5.8
Date: Wed, 05 Feb 2025 08:22:00 +0000
Message-ID: <379534.patch.dc4d32a62860@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534/commits/dc4d32a62860baa00971414dbe6786c253e0b7c8
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed the following automatic androidenv updates:

- platforms: 35 -> 36
- sources: 35 -> 36
- build-tools: 35.0.1 -> 36.0.0
- cmdline-tools: 17.0 -> 19.0
- skiaparser: 6 -> 7
- cmake: 3.31.5 -> 3.31.6
- emulator: 35.4.8 -> 35.5.8

Tests exited with status: 0

Last 100 lines of output:
```
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/r8gajll0yb0c08hd734lyj3jmqav3p9a-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/ycli2afmijaqi9vmv6rwz4jbcrbly3x7-unzip-6.0/lib'),
          PosixPath('/nix/store/43jxq9r017vpwkmph5x4mphk38r8v3fp-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/5z8ff1wfq3f5yd74jbv3g5vzd27cq0nh-die-hook/lib'),
          PosixPath('/nix/store/yip39c32hz27ix425p14q6pw7w8i598g-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/214vrsiv784x6marqh27ips2r4p6pq34-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/b1y4f1xab6svz8in8azp7c8bl5r6sx2s-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/nk427kbyf9l6fpfdxb8hmrq2nlkl8nfl-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/qjb61crwqjr60mgd75z8cfx0cmjgd1i9-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/r8gajll0yb0c08hd734lyj3jmqav3p9a-binutils-wrapper-2.43.1/lib')],
 'paths': [PosixPath('.')],
 'recursive': True,
 'runtime_dependencies': []}
auto-patchelf: 0 dependencies could not be satisfied
patching script interpreter paths in /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.screenshot2-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.lint-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.avdmanager-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.d8-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.sdkmanager-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.r8-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.profgen-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.apkanalyzer-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.resourceshrinker-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/cmdline-tools/19.0/bin/.retrace-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
[=======================================] 100% Fetch remote repository...
Auto-selecting single ABI x86_64
Running phase: fixupPhase
checking for references to /build/ in /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk...
patching script interpreter paths in /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/apkanalyzer to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.retrace-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.r8-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.screenshot2-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/retrace to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.d8-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.resourceshrinker-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.sdkmanager-wrapped_ to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.profgen-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/d8 to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/lint to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.lint-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/profgen to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.apkanalyzer-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/avdmanager to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.avdmanager-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/screenshot2 to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/.sdkmanager-wrapped to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/resourceshrinker to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/sdkmanager to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
rewriting symlink /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/bin/r8 to be relative to /nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk
building '/nix/store/q2gng1mpi5n05nd47rjndkyar7ix11py-shell-sdkmanager-licenses-test.drv'...
building '/nix/store/dgj4jknvdwj240hkilp3bjny3qhfryfm-shell-sdkmanager-packages-test.drv'...
Do you wish to create a custom hardware profile? [no]
AVD 'testAVD' deleted.
Warning: Observed package id 'ndk;28.0.13004108' in inconsistent location '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk-bundle' (Expected '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk/28.0.13004108')
Warning: Observed package id 'ndk;28.0.13004108' in inconsistent location '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk-bundle' (Expected '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk/28.0.13004108')
Warning: Observed package id 'ndk;28.0.13004108' in inconsistent location '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk-bundle' (Expected '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk/28.0.13004108')
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-6.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-5.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-4.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-3.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-2.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-1.xml
Warning: Failed to download any source lists!
Warning: IO exception while downloading manifest
Warning: IO exception while downloading manifest
Warning: Observed package id 'ndk;28.0.13004108' in inconsistent location '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk-bundle' (Expected '/nix/store/pxy9rcwwpp1r54azmh9aqw3i8pin2m9k-androidsdk/libexec/android-sdk/ndk/28.0.13004108')
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-6.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-5.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-4.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-3.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-2.xml
Warning: Failed to connect to host: https://dl.google.com/android/repository/addons_list-1.xml
Warning: Failed to download any source lists!
Warning: IO exception while downloading manifest
Warning: IO exception while downloading manifest
Warning: Still waiting for package manifests to be fetched remotely.
Warning: Still waiting for package manifests to be fetched remotely.
building '/nix/store/0dhv47xy0dv9dhshkd1cakm815zvm5kd-androidenv-test-suite.drv'...
/nix/store/1498sa9cvh8fkp1gm7s6kc5ivrrjy099-androidenv-test-suite
```
---
 pkgs/development/mobile/androidenv/repo.json | 2078 ++++++++++++------
 1 file changed, 1418 insertions(+), 660 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index b6314fdb85a1..26dc4252f547 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -91,7 +91,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -156,7 +156,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -233,7 +233,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -280,7 +280,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -357,7 +357,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -404,7 +404,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -483,7 +483,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -576,7 +576,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -669,7 +669,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -762,7 +762,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -855,7 +855,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -948,7 +948,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -1041,7 +1041,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -1134,7 +1134,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-23",
@@ -1227,7 +1227,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -1320,7 +1320,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -1413,7 +1413,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -1478,7 +1478,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -1543,7 +1543,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1608,7 +1608,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1673,7 +1673,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1738,7 +1738,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1803,7 +1803,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1869,7 +1869,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1900,7 +1900,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1931,7 +1931,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1960,7 +1960,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -2010,7 +2010,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -2036,7 +2036,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -2072,7 +2072,7 @@
         }
       },
       "displayName": "Google Play services",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -2101,7 +2101,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -2130,7 +2130,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -2168,7 +2168,7 @@
         }
       },
       "displayName": "Google Repository",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -2197,7 +2197,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -2226,7 +2226,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -2256,7 +2256,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -2285,7 +2285,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -2314,7 +2314,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20139,
+      "last-available-day": 20174,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -2984,7 +2984,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -3030,7 +3030,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -3078,7 +3078,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -3130,7 +3130,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -3179,7 +3179,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -3229,7 +3229,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -3275,7 +3275,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -3323,7 +3323,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -3375,7 +3375,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -3431,7 +3431,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -3470,7 +3470,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -3516,7 +3516,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -3564,7 +3564,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -3616,7 +3616,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -3672,7 +3672,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -3711,7 +3711,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -3757,7 +3757,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -3811,7 +3811,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -3863,7 +3863,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -3919,7 +3919,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -3965,7 +3965,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -4013,7 +4013,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -4065,7 +4065,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -4121,7 +4121,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -4167,7 +4167,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -4215,7 +4215,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -4267,7 +4267,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -4316,7 +4316,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -4353,7 +4353,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -4392,7 +4392,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -4438,7 +4438,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -4484,7 +4484,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -4530,7 +4530,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -4571,7 +4571,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -4623,7 +4623,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -4675,7 +4675,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -4727,7 +4727,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -4776,7 +4776,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -4815,7 +4815,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -4861,7 +4861,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -4907,7 +4907,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -4953,7 +4953,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -4994,7 +4994,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -5046,7 +5046,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -5098,7 +5098,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -5150,7 +5150,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -5199,7 +5199,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -5243,7 +5243,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -5282,7 +5282,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -5328,7 +5328,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -5374,7 +5374,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -5420,7 +5420,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -5461,7 +5461,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -5513,7 +5513,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -5565,7 +5565,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -5617,7 +5617,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -5673,7 +5673,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -5712,7 +5712,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -5758,7 +5758,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -5804,7 +5804,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -5850,7 +5850,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -5898,7 +5898,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -5950,7 +5950,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -6002,7 +6002,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -6056,7 +6056,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -6112,7 +6112,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -6158,7 +6158,7 @@
             }
           },
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -6202,7 +6202,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -6241,7 +6241,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -6287,7 +6287,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -6333,7 +6333,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -6374,7 +6374,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -6426,7 +6426,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -6478,7 +6478,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -6530,7 +6530,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -6584,7 +6584,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -6655,7 +6655,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -6701,7 +6701,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -6752,7 +6752,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -6796,7 +6796,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -6840,7 +6840,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -6891,7 +6891,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -6958,7 +6958,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -7025,7 +7025,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -7094,7 +7094,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -7150,7 +7150,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -7201,7 +7201,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -7245,7 +7245,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -7289,7 +7289,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -7340,7 +7340,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -7407,7 +7407,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -7476,7 +7476,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -7537,7 +7537,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -7582,7 +7582,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -7628,7 +7628,7 @@
             }
           },
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -7679,7 +7679,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -7716,7 +7716,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -7753,7 +7753,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -7804,7 +7804,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -7871,7 +7871,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -7938,7 +7938,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -7997,7 +7997,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -8064,7 +8064,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -8131,7 +8131,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -8192,7 +8192,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -8252,7 +8252,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -8291,7 +8291,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -8354,7 +8354,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -8417,7 +8417,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -8450,8 +8450,8 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "5ef4888ce47a24a9e96e45418f9fd26f1c8e0f13",
-              "size": 1170272392,
+              "sha1": "f96b1ee677f1bd2ddcff0b93485e9c65db2e6160",
+              "size": 1170273162,
               "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-29_r13.zip"
             }
           ],
@@ -8468,7 +8468,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -8507,9 +8507,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "8dc45a7406b922116f2121f6826868c2e7087389",
-              "size": 1133056400,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86-29_r12.zip"
+              "sha1": "7eb6ddbea82b94978f7c708fe09a05d8b977f9e9",
+              "size": 1136013362,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86-29_r13.zip"
             }
           ],
           "dependencies": {
@@ -8525,13 +8525,13 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
           "revision": "29-google_apis-x86",
           "revision-details": {
-            "major:0": "12"
+            "major:0": "13"
           },
           "type-details": {
             "abi:3": "x86",
@@ -8564,9 +8564,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "8392b93dc05c380bb0e6b2375ba318c14b263b37",
-              "size": 1313280930,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-29_r12.zip"
+              "sha1": "50c2953ab13f312ed797a961577ee74a911d087d",
+              "size": 1314706136,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-29_r13.zip"
             }
           ],
           "dependencies": {
@@ -8582,13 +8582,13 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
           "revision": "29-google_apis-x86_64",
           "revision-details": {
-            "major:0": "12"
+            "major:0": "13"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -8622,17 +8622,10 @@
           "archives": [
             {
               "arch": "all",
-              "os": "macosx",
-              "sha1": "47705387b8fbbfe87e3679d272c29f7064defba8",
-              "size": 1242979582,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-29_r09-darwin.zip"
-            },
-            {
-              "arch": "all",
-              "os": "linux",
-              "sha1": "47705387b8fbbfe87e3679d272c29f7064defba8",
-              "size": 1242979582,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-29_r09-linux.zip"
+              "os": "all",
+              "sha1": "4827a12df810087c899f522abe227f250a101548",
+              "size": 1167440660,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-29_r09.zip"
             }
           ],
           "dependencies": {
@@ -8648,7 +8641,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -8686,10 +8679,10 @@
           "archives": [
             {
               "arch": "all",
-              "os": "windows",
-              "sha1": "1c45e690e9ee6a44f40549e9fb68d3fd52ba4970",
-              "size": 1153916727,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-29_r08-windows.zip"
+              "os": "all",
+              "sha1": "f5cf2ac122f1a0d8a4a9361f786f79f48c54ccc3",
+              "size": 1161024570,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-29_r09.zip"
             },
             {
               "arch": "all",
@@ -8712,9 +8705,9 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "28",
-                "micro:2": "9",
-                "minor:1": "1"
+                "major:0": "30",
+                "micro:2": "2",
+                "minor:1": "8"
               }
             },
             "dependency:1": {
@@ -8729,13 +8722,13 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
           "revision": "29-google_apis_playstore-x86",
           "revision-details": {
-            "major:0": "8"
+            "major:0": "9"
           },
           "type-details": {
             "abi:3": "x86",
@@ -8767,10 +8760,10 @@
           "archives": [
             {
               "arch": "all",
-              "os": "windows",
-              "sha1": "94835980b4a6eaeeb41936d7fb1381698e48433a",
-              "size": 1322004798,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-windows.zip"
+              "os": "all",
+              "sha1": "96569c901288b5c29f3699c481ac491eadf368d1",
+              "size": 1328071660,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r09.zip"
             },
             {
               "arch": "all",
@@ -8793,9 +8786,9 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "28",
-                "micro:2": "9",
-                "minor:1": "1"
+                "major:0": "30",
+                "micro:2": "2",
+                "minor:1": "8"
               }
             },
             "dependency:1": {
@@ -8810,13 +8803,13 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
           "revision": "29-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "8"
+            "major:0": "9"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -8871,7 +8864,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -8931,7 +8924,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -8977,7 +8970,7 @@
             }
           },
           "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear/arm64-v8a",
@@ -9021,7 +9014,7 @@
             }
           },
           "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear/x86",
@@ -9060,7 +9053,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -9109,7 +9102,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -9160,7 +9153,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -9227,7 +9220,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -9294,7 +9287,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -9360,7 +9353,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -9441,7 +9434,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -9522,7 +9515,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -9593,7 +9586,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -9652,7 +9645,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -9703,7 +9696,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -9752,7 +9745,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -9813,7 +9806,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -9880,7 +9873,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -9956,7 +9949,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -10023,7 +10016,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -10084,7 +10077,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -10137,7 +10130,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -10192,7 +10185,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -10241,7 +10234,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -10302,7 +10295,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -10369,7 +10362,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -10445,7 +10438,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -10526,7 +10519,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -10587,7 +10580,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -10640,7 +10633,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -10705,7 +10698,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -10764,7 +10757,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -10810,7 +10803,7 @@
             }
           },
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -10854,7 +10847,7 @@
             }
           },
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -10905,7 +10898,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -10954,7 +10947,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -11015,7 +11008,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -11082,7 +11075,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -11151,7 +11144,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -11218,7 +11211,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -11293,7 +11286,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -11342,7 +11335,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -11405,7 +11398,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -11465,7 +11458,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -11505,7 +11498,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -11542,7 +11535,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -11593,7 +11586,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -11642,7 +11635,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -11703,7 +11696,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -11771,7 +11764,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -11841,7 +11834,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -11910,7 +11903,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -11973,7 +11966,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
@@ -12026,7 +12019,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
@@ -12095,7 +12088,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -12144,7 +12137,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -12185,7 +12178,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -12217,7 +12210,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -12263,7 +12256,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -12308,7 +12301,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -12355,7 +12348,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -12413,7 +12406,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -12473,7 +12466,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -12531,7 +12524,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -12591,7 +12584,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-page_size_16kb-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -12653,7 +12646,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-35-page_size_16kb-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -12695,6 +12688,74 @@
       }
     },
     "35x": {
+      "android-wear": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "85f302e4038789563b3075c744645d06762a523c",
+              "size": 1235397800,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-35-ext15_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
+          "last-available-day": 20174,
+          "license": "android-sdk-license",
+          "name": "system-image-35x-android-wear-arm64-v8a",
+          "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
+          "revision": "35x-android-wear-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "35x",
+            "base-extension:2": "false",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "15",
+            "tag:3": {
+              "display:1": "Wear OS 5.1",
+              "id:0": "android-wear"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "70b5cc9e0a070bb485113fba38df782aa3e21782",
+              "size": 1230585003,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-35-ext15_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
+          "last-available-day": 20174,
+          "license": "android-sdk-license",
+          "name": "system-image-35x-android-wear-x86_64",
+          "path": "system-images/android-35-ext15/android-wear/x86_64",
+          "revision": "35x-android-wear-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "x86_64",
+            "api-level:0": "35x",
+            "base-extension:2": "false",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "15",
+            "tag:3": {
+              "display:1": "Wear OS 5.1",
+              "id:0": "android-wear"
+            }
+          }
+        }
+      },
       "google_apis_playstore": {
         "arm64-v8a": {
           "archives": [
@@ -12719,7 +12780,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext14/google_apis_playstore/arm64-v8a",
@@ -12768,7 +12829,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext14/google_apis_playstore/x86_64",
@@ -12796,16 +12857,16 @@
         }
       }
     },
-    "Baklava": {
+    "36": {
       "google_apis": {
         "arm64-v8a": {
           "archives": [
             {
               "arch": "all",
               "os": "all",
-              "sha1": "012427119cb7382eaea36bde92172cccd1eb2b7c",
-              "size": 1813124028,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-Baklava_r04.zip"
+              "sha1": "82c8c75e78c73e80a663472f278e61ae3219ff7e",
+              "size": 1814357571,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-36_r05.zip"
             }
           ],
           "dependencies": {
@@ -12821,28 +12882,27 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
-          "name": "system-image-Baklava-google_apis-arm64-v8a",
-          "path": "system-images/android-Baklava/google_apis/arm64-v8a",
-          "revision": "Baklava-google_apis-arm64-v8a",
+          "name": "system-image-36-google_apis-arm64-v8a",
+          "path": "system-images/android-36/google_apis/arm64-v8a",
+          "revision": "36-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
-            "abi:6": "arm64-v8a",
-            "api-level:0": "35",
-            "base-extension:3": "true",
-            "codename:1": "Baklava",
+            "abi:5": "arm64-v8a",
+            "api-level:0": "36",
+            "base-extension:2": "true",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "16",
-            "tag:4": {
+            "extension-level:1": "17",
+            "tag:3": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
             },
-            "vendor:5": {
+            "vendor:4": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -12853,9 +12913,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "a5158e787b4357422a8ebe971e2a310930adcb70",
-              "size": 1822731345,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-Baklava_r04.zip"
+              "sha1": "069c5654cb549e7ff7c817e7023d0c680a623f8c",
+              "size": 1706610245,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-36_r05.zip"
             }
           ],
           "dependencies": {
@@ -12871,28 +12931,27 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
-          "name": "system-image-Baklava-google_apis-x86_64",
-          "path": "system-images/android-Baklava/google_apis/x86_64",
-          "revision": "Baklava-google_apis-x86_64",
+          "name": "system-image-36-google_apis-x86_64",
+          "path": "system-images/android-36/google_apis/x86_64",
+          "revision": "36-google_apis-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
-            "abi:6": "x86_64",
-            "api-level:0": "35",
-            "base-extension:3": "true",
-            "codename:1": "Baklava",
+            "abi:5": "x86_64",
+            "api-level:0": "36",
+            "base-extension:2": "true",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "16",
-            "tag:4": {
+            "extension-level:1": "17",
+            "tag:3": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
             },
-            "vendor:5": {
+            "vendor:4": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -12905,9 +12964,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "a04a36068b98b2fee3dea444425c4e38e6431876",
-              "size": 1832396476,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-Baklava_r04.zip"
+              "sha1": "1605ca6608e2e83f250c4375e15489ade9169c52",
+              "size": 1835226829,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-36_r05.zip"
             }
           ],
           "dependencies": {
@@ -12923,28 +12982,27 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
-          "name": "system-image-Baklava-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-Baklava/google_apis_playstore/arm64-v8a",
-          "revision": "Baklava-google_apis_playstore-arm64-v8a",
+          "name": "system-image-36-google_apis_playstore-arm64-v8a",
+          "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
+          "revision": "36-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
-            "abi:6": "arm64-v8a",
-            "api-level:0": "35",
-            "base-extension:3": "true",
-            "codename:1": "Baklava",
+            "abi:5": "arm64-v8a",
+            "api-level:0": "36",
+            "base-extension:2": "true",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "16",
-            "tag:4": {
+            "extension-level:1": "17",
+            "tag:3": {
               "display:1": "Google Play",
               "id:0": "google_apis_playstore"
             },
-            "vendor:5": {
+            "vendor:4": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -12955,9 +13013,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "1b274676d5920772015689ce480763caf6c72cd7",
-              "size": 1856730222,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-Baklava_r04.zip"
+              "sha1": "b24c50ec8e211cc116f448b67f49ed482c55bd55",
+              "size": 1741001393,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-36_r05.zip"
             }
           ],
           "dependencies": {
@@ -12973,28 +13031,27 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
-          "name": "system-image-Baklava-google_apis_playstore-x86_64",
-          "path": "system-images/android-Baklava/google_apis_playstore/x86_64",
-          "revision": "Baklava-google_apis_playstore-x86_64",
+          "name": "system-image-36-google_apis_playstore-x86_64",
+          "path": "system-images/android-36/google_apis_playstore/x86_64",
+          "revision": "36-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
-            "abi:6": "x86_64",
-            "api-level:0": "35",
-            "base-extension:3": "true",
-            "codename:1": "Baklava",
+            "abi:5": "x86_64",
+            "api-level:0": "36",
+            "base-extension:2": "true",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "16",
-            "tag:4": {
+            "extension-level:1": "17",
+            "tag:3": {
               "display:1": "Google Play",
               "id:0": "google_apis_playstore"
             },
-            "vendor:5": {
+            "vendor:4": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -13007,9 +13064,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "fc3cf2d62ae0705ee0411d59e15fcb9d5e062f61",
-              "size": 1890722992,
-              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-playstore-ps16k-Baklava_r04.zip"
+              "sha1": "da544188ab47a89f4b3cf6614523cf3cb3440129",
+              "size": 1887754420,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-playstore-ps16k-36_r05.zip"
             }
           ],
           "dependencies": {
@@ -13025,32 +13082,31 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-arm-dbt-license",
-          "name": "system-image-Baklava-page_size_16kb-arm64-v8a",
-          "path": "system-images/android-Baklava/google_apis_playstore_ps16k/arm64-v8a",
-          "revision": "Baklava-page_size_16kb-arm64-v8a",
+          "name": "system-image-36-page_size_16kb-arm64-v8a",
+          "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
+          "revision": "36-page_size_16kb-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
-            "abi:7": "arm64-v8a",
-            "api-level:0": "35",
-            "base-extension:3": "true",
-            "codename:1": "Baklava",
+            "abi:6": "arm64-v8a",
+            "api-level:0": "36",
+            "base-extension:2": "true",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "16",
-            "tag:4": {
+            "extension-level:1": "17",
+            "tag:3": {
               "display:1": "16 KB Page Size",
               "id:0": "page_size_16kb"
             },
-            "tag:5": {
+            "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
             },
-            "vendor:6": {
+            "vendor:5": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -13061,9 +13117,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "10a84e0c1cbc56d6cd1cf6de17890603a88de395",
-              "size": 1862515759,
-              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-playstore-ps16k-Baklava_r04.zip"
+              "sha1": "d1f4ccf971300511e5f8d606c6d5fabf97647b36",
+              "size": 1738939657,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-playstore-ps16k-36_r05.zip"
             }
           ],
           "dependencies": {
@@ -13079,32 +13135,31 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM Intel x86_64 Atom System Image",
-          "last-available-day": 20139,
+          "last-available-day": 20174,
           "license": "android-sdk-license",
-          "name": "system-image-Baklava-page_size_16kb-x86_64",
-          "path": "system-images/android-Baklava/google_apis_playstore_ps16k/x86_64",
-          "revision": "Baklava-page_size_16kb-x86_64",
+          "name": "system-image-36-page_size_16kb-x86_64",
+          "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
+          "revision": "36-page_size_16kb-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
-            "abi:7": "x86_64",
-            "api-level:0": "35",
-            "base-extension:3": "true",
-            "codename:1": "Baklava",
+            "abi:6": "x86_64",
+            "api-level:0": "36",
+            "base-extension:2": "true",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "16",
-            "tag:4": {
+            "extension-level:1": "17",
+            "tag:3": {
               "display:1": "16 KB Page Size",
               "id:0": "page_size_16kb"
             },
-            "tag:5": {
+            "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
             },
-            "vendor:6": {
+            "vendor:5": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -13112,15 +13167,16 @@
         }
       }
     },
-    "TiramisuPrivacySandbox": {
+    "Baklava": {
       "google_apis": {
         "arm64-v8a": {
           "archives": [
             {
+              "arch": "all",
               "os": "all",
-              "sha1": "fc34553283bcd0a52966e503d2a20f7de33a2600",
-              "size": 1630843209,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-TiramisuPrivacySandbox_r01.zip"
+              "sha1": "012427119cb7382eaea36bde92172cccd1eb2b7c",
+              "size": 1813124028,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-Baklava_r04.zip"
             }
           ],
           "dependencies": {
@@ -13129,27 +13185,342 @@
                 "path": "emulator"
               },
               "min-revision:0": {
-                "major:0": "30",
-                "micro:2": "3",
-                "minor:1": "7"
+                "major:0": "35",
+                "micro:2": "10",
+                "minor:1": "2"
               }
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
-          "license": "android-sdk-license",
-          "name": "system-image-TiramisuPrivacySandbox-google_apis-arm64-v8a",
-          "path": "system-images/android-TiramisuPrivacySandbox/google_apis/arm64-v8a",
-          "revision": "TiramisuPrivacySandbox-google_apis-arm64-v8a",
+          "last-available-day": 20174,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-Baklava-google_apis-arm64-v8a",
+          "path": "system-images/android-Baklava/google_apis/arm64-v8a",
+          "revision": "Baklava-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "1"
+            "major:0": "4"
           },
           "type-details": {
-            "abi:4": "arm64-v8a",
-            "api-level:0": "33",
-            "codename:1": "TiramisuPrivacySandbox",
-            "element-attributes": {
-              "xsi:type": "ns12:sysImgDetailsType"
+            "abi:6": "arm64-v8a",
+            "api-level:0": "35",
+            "base-extension:3": "true",
+            "codename:1": "Baklava",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "16",
+            "tag:4": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "a5158e787b4357422a8ebe971e2a310930adcb70",
+              "size": 1822731345,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-Baklava_r04.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "35",
+                "micro:2": "10",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Google APIs Intel x86_64 Atom System Image",
+          "last-available-day": 20174,
+          "license": "android-sdk-license",
+          "name": "system-image-Baklava-google_apis-x86_64",
+          "path": "system-images/android-Baklava/google_apis/x86_64",
+          "revision": "Baklava-google_apis-x86_64",
+          "revision-details": {
+            "major:0": "4"
+          },
+          "type-details": {
+            "abi:6": "x86_64",
+            "api-level:0": "35",
+            "base-extension:3": "true",
+            "codename:1": "Baklava",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "16",
+            "tag:4": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
+      "google_apis_playstore": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "a04a36068b98b2fee3dea444425c4e38e6431876",
+              "size": 1832396476,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-Baklava_r04.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "35",
+                "micro:2": "10",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Google Play ARM 64 v8a System Image",
+          "last-available-day": 20174,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-Baklava-google_apis_playstore-arm64-v8a",
+          "path": "system-images/android-Baklava/google_apis_playstore/arm64-v8a",
+          "revision": "Baklava-google_apis_playstore-arm64-v8a",
+          "revision-details": {
+            "major:0": "4"
+          },
+          "type-details": {
+            "abi:6": "arm64-v8a",
+            "api-level:0": "35",
+            "base-extension:3": "true",
+            "codename:1": "Baklava",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "16",
+            "tag:4": {
+              "display:1": "Google Play",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "1b274676d5920772015689ce480763caf6c72cd7",
+              "size": 1856730222,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-Baklava_r04.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "35",
+                "micro:2": "10",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 20174,
+          "license": "android-sdk-license",
+          "name": "system-image-Baklava-google_apis_playstore-x86_64",
+          "path": "system-images/android-Baklava/google_apis_playstore/x86_64",
+          "revision": "Baklava-google_apis_playstore-x86_64",
+          "revision-details": {
+            "major:0": "4"
+          },
+          "type-details": {
+            "abi:6": "x86_64",
+            "api-level:0": "35",
+            "base-extension:3": "true",
+            "codename:1": "Baklava",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "16",
+            "tag:4": {
+              "display:1": "Google Play",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
+      "page_size_16kb": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "fc3cf2d62ae0705ee0411d59e15fcb9d5e062f61",
+              "size": 1890722992,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-playstore-ps16k-Baklava_r04.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "35",
+                "micro:2": "10",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
+          "last-available-day": 20174,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-Baklava-page_size_16kb-arm64-v8a",
+          "path": "system-images/android-Baklava/google_apis_playstore_ps16k/arm64-v8a",
+          "revision": "Baklava-page_size_16kb-arm64-v8a",
+          "revision-details": {
+            "major:0": "4"
+          },
+          "type-details": {
+            "abi:7": "arm64-v8a",
+            "api-level:0": "35",
+            "base-extension:3": "true",
+            "codename:1": "Baklava",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "16",
+            "tag:4": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "tag:5": {
+              "display:1": "Google APIs PlayStore",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:6": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "10a84e0c1cbc56d6cd1cf6de17890603a88de395",
+              "size": 1862515759,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-playstore-ps16k-Baklava_r04.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "35",
+                "micro:2": "10",
+                "minor:1": "2"
+              }
+            }
+          },
+          "displayName": "Pre-Release 16 KB Page Size Google Play ARM Intel x86_64 Atom System Image",
+          "last-available-day": 20174,
+          "license": "android-sdk-license",
+          "name": "system-image-Baklava-page_size_16kb-x86_64",
+          "path": "system-images/android-Baklava/google_apis_playstore_ps16k/x86_64",
+          "revision": "Baklava-page_size_16kb-x86_64",
+          "revision-details": {
+            "major:0": "4"
+          },
+          "type-details": {
+            "abi:7": "x86_64",
+            "api-level:0": "35",
+            "base-extension:3": "true",
+            "codename:1": "Baklava",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:2": "16",
+            "tag:4": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "tag:5": {
+              "display:1": "Google APIs PlayStore",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:6": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      }
+    },
+    "TiramisuPrivacySandbox": {
+      "google_apis": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "fc34553283bcd0a52966e503d2a20f7de33a2600",
+              "size": 1630843209,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-TiramisuPrivacySandbox_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "3",
+                "minor:1": "7"
+              }
+            }
+          },
+          "displayName": "Google APIs ARM 64 v8a System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-TiramisuPrivacySandbox-google_apis-arm64-v8a",
+          "path": "system-images/android-TiramisuPrivacySandbox/google_apis/arm64-v8a",
+          "revision": "TiramisuPrivacySandbox-google_apis-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "33",
+            "codename:1": "TiramisuPrivacySandbox",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:2": {
               "display:1": "Google APIs",
@@ -13900,16 +14271,16 @@
     }
   },
   "latest": {
-    "build-tools": "35.0.1",
-    "cmake": "3.31.5",
-    "cmdline-tools": "17.0",
-    "emulator": "35.4.8",
+    "build-tools": "36.0.0",
+    "cmake": "3.31.6",
+    "cmdline-tools": "19.0",
+    "emulator": "35.5.8",
     "ndk": "28.0.13004108",
     "ndk-bundle": "22.1.7171670",
     "platform-tools": "35.0.2",
-    "platforms": "35",
-    "skiaparser": "6",
-    "sources": "35",
+    "platforms": "36",
+    "skiaparser": "7",
+    "sources": "36",
     "tools": "26.1.1"
   },
   "licenses": {
@@ -13975,7 +14346,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14024,7 +14395,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14073,7 +14444,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14122,7 +14493,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14171,7 +14542,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14220,7 +14591,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14269,7 +14640,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14318,7 +14689,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14367,7 +14738,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -14415,7 +14786,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -14463,7 +14834,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14512,7 +14883,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14561,7 +14932,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14610,7 +14981,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14659,7 +15030,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14708,7 +15079,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -14756,7 +15127,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14805,7 +15176,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -14853,7 +15224,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14902,7 +15273,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -14950,7 +15321,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -14998,7 +15369,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -15046,7 +15417,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -15094,7 +15465,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -15142,7 +15513,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -15190,7 +15561,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -15238,7 +15609,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -15286,7 +15657,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -15334,7 +15705,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -15382,7 +15753,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -15430,7 +15801,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -15478,7 +15849,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -15526,7 +15897,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -15574,7 +15945,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -15622,7 +15993,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -15670,7 +16041,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -15718,7 +16089,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -15766,7 +16137,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -15814,7 +16185,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -15862,7 +16233,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15912,7 +16283,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15962,7 +16333,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -16010,7 +16381,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -16058,7 +16429,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -16106,7 +16477,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -16154,7 +16525,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16204,7 +16575,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16254,7 +16625,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16304,7 +16675,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -16352,7 +16723,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -16400,7 +16771,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -16448,7 +16819,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -16496,7 +16867,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -16544,7 +16915,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -16592,7 +16963,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -16633,7 +17004,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -16674,7 +17045,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -16715,7 +17086,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -16757,7 +17128,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -16798,7 +17169,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -16839,7 +17210,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -16880,7 +17251,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -16921,7 +17292,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -16962,7 +17333,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -17004,7 +17375,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -17046,7 +17417,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -17127,7 +17498,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -17168,7 +17539,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -17210,7 +17581,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -17252,7 +17623,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -17294,7 +17665,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -17336,7 +17707,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -17352,6 +17723,47 @@
           }
         }
       },
+      "36.0.0": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "b0b6376977657e8ad9b969bacf4093601da2c6fb",
+            "size": 63737259,
+            "url": "https://dl.google.com/android/repository/build-tools_r36_linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "f16ccffd34de8790dede813a6c7d8e2c11a27b50",
+            "size": 58699878,
+            "url": "https://dl.google.com/android/repository/build-tools_r36_windows.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "199ae0047ee61e842f8ee0c6d3918e44fb9a1f83",
+            "size": 79121749,
+            "url": "https://dl.google.com/android/repository/build-tools_r36_macosx.zip"
+          }
+        ],
+        "displayName": "Android SDK Build-Tools 36",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "build-tools",
+        "path": "build-tools/36.0.0",
+        "revision": "36.0.0",
+        "revision-details": {
+          "major:0": "36",
+          "micro:2": "0",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "36.0.0-rc1": {
         "archives": [
           {
@@ -17377,7 +17789,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -17419,7 +17831,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -17461,7 +17873,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -17503,7 +17915,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -17554,7 +17966,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -17595,7 +18007,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -17636,7 +18048,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -17677,7 +18089,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -17718,7 +18130,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -17759,7 +18171,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -17800,7 +18212,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -17841,7 +18253,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -17882,7 +18294,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -17923,7 +18335,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -17939,6 +18351,47 @@
           }
         }
       },
+      "3.31.6": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "a54551dabd5daf8cc99f7f51769fd00ca759be0a",
+            "size": 30771638,
+            "url": "https://dl.google.com/android/repository/cmake-3.31.6-linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "78c3bf819d7bf6144783aeef06c5f9cbd3f8f5a9",
+            "size": 42861179,
+            "url": "https://dl.google.com/android/repository/cmake-3.31.6-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "1efbef168291afc5d6ae449b1a016f8bf034b0fc",
+            "size": 20491843,
+            "url": "https://dl.google.com/android/repository/cmake-3.31.6-windows.zip"
+          }
+        ],
+        "displayName": "CMake 3.31.6",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "cmake",
+        "path": "cmake/3.31.6",
+        "revision": "3.31.6",
+        "revision-details": {
+          "major:0": "3",
+          "micro:2": "6",
+          "minor:1": "31"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "3.6.4111459": {
         "archives": [
           {
@@ -17971,7 +18424,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -18014,7 +18467,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -18054,7 +18507,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -18132,7 +18585,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -18248,7 +18701,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -18326,7 +18779,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -18366,7 +18819,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -18407,7 +18860,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -18448,7 +18901,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -18488,7 +18941,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -18529,7 +18982,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -18544,6 +18997,46 @@
           }
         }
       },
+      "19.0": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "5fdcc763663eefb86a5b8879697aa6088b041e70",
+            "size": 164760899,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-13114758_latest.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "c3e06a1959762e89167d1cbaa988605f6f7c1d24",
+            "size": 143250852,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac-13114758_latest.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "54a582f3bf73e04253602f2d1c80bd5868aac115",
+            "size": 143040480,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-13114758_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/19.0",
+        "revision": "19.0",
+        "revision-details": {
+          "major:0": "19",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "19.0-rc01": {
         "archives": [
           {
@@ -18569,7 +19062,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -18610,7 +19103,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -18651,7 +19144,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -18691,7 +19184,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -18731,7 +19224,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -18771,7 +19264,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -18811,7 +19304,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -18851,7 +19344,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -18891,7 +19384,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -18931,7 +19424,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -19960,6 +20453,54 @@
           }
         }
       },
+      "35.4.9": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "dc8d58c3948dcfa946417afaa60ad397c7329765",
+            "size": 298118508,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-13025442.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "230baf96ebcb0d27779e5bd55ffeab7cfa98294c",
+            "size": 393818294,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13025442.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "08ff527ae85394e8d9957d5ea17fffdc14abf035",
+            "size": 311961707,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13025442.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "819cf13914861226713ca61beb9cbc01165d5044",
+            "size": 421982739,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13025442.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.4.9",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "9",
+          "minor:1": "4"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "35.5.2": {
         "archives": [
           {
@@ -20020,35 +20561,131 @@
           {
             "arch": "x64",
             "os": "macosx",
-            "sha1": "5f2004b9cf55db7473803069e77c5facce07a585",
-            "size": 401205692,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13023280.zip"
+            "sha1": "5f2004b9cf55db7473803069e77c5facce07a585",
+            "size": 401205692,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13023280.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "4c997b00e0814603fbab1a19821ecda469e0cbec",
+            "size": 319180896,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13023280.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "7b1bdb613b34af21fd5888c811999ba173e553a9",
+            "size": 429277282,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13023280.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20139,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.5.3",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "3",
+          "minor:1": "5"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "35.5.8": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "30a3e80f55f09d64ffc72e7ecd4dc962e2385fad",
+            "size": 301171981,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-13181580.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "ab51e1aaa71e1c95ac96b0087af0442ac80a62d6",
+            "size": 394047089,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13181580.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "cee00a0495b1cdde264e71c364f411b6f84ca3bc",
+            "size": 312156337,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13181580.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "11fb3933985bb97b49861ef42299c8a3800bc9d7",
+            "size": 423381031,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13181580.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.5.8",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "8",
+          "minor:1": "5"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "35.6.2": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "d895e040a36a339490b44187bb57d09aa0e9e514",
+            "size": 323950884,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-13248170.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "5c46bfdbb66bad0926ea01028e7224b7c10ee1f7",
+            "size": 401371702,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13248170.zip"
           },
           {
             "arch": "aarch64",
             "os": "macosx",
-            "sha1": "4c997b00e0814603fbab1a19821ecda469e0cbec",
-            "size": 319180896,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13023280.zip"
+            "sha1": "8ef0aeaa7b1224bf66021c077885741eab64a42f",
+            "size": 319286666,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13248170.zip"
           },
           {
             "arch": "x64",
             "os": "windows",
-            "sha1": "7b1bdb613b34af21fd5888c811999ba173e553a9",
-            "size": 429277282,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13023280.zip"
+            "sha1": "d9bbf3b50551e8a68df56b137c7cdb14428c8b5b",
+            "size": 429402312,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13248170.zip"
           }
         ],
         "displayName": "Android Emulator",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "emulator",
         "path": "emulator",
-        "revision": "35.5.3",
+        "revision": "35.6.2",
         "revision-details": {
           "major:0": "35",
-          "micro:2": "3",
-          "minor:1": "5"
+          "micro:2": "2",
+          "minor:1": "6"
         },
         "type-details": {
           "element-attributes": {
@@ -20180,7 +20817,7 @@
           }
         },
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -20242,7 +20879,7 @@
           }
         },
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -20304,7 +20941,7 @@
           }
         },
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -20366,7 +21003,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -20429,7 +21066,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -20491,7 +21128,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -20555,7 +21192,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -20619,7 +21256,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -20681,7 +21318,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -20729,7 +21366,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -20778,7 +21415,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -20826,7 +21463,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -20882,7 +21519,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -20938,7 +21575,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -20993,7 +21630,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -21049,7 +21686,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -21104,7 +21741,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -21159,7 +21796,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -21214,7 +21851,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -21270,7 +21907,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -21325,7 +21962,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -21380,7 +22017,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -21436,7 +22073,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -21492,7 +22129,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -21548,7 +22185,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -21597,7 +22234,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -21646,7 +22283,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -21695,7 +22332,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -21743,7 +22380,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -21791,7 +22428,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -21839,7 +22476,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -21888,7 +22525,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -21937,7 +22574,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -21986,7 +22623,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -22034,7 +22671,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -22083,7 +22720,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -22132,7 +22769,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -22181,7 +22818,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -22230,7 +22867,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -22278,7 +22915,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -22326,7 +22963,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -22374,7 +23011,7 @@
           }
         },
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -22416,7 +23053,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -22458,7 +23095,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -22499,7 +23136,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -22540,7 +23177,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -22581,7 +23218,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -22622,7 +23259,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -22664,7 +23301,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -22706,7 +23343,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -22747,7 +23384,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -22788,7 +23425,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -22829,7 +23466,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -22871,7 +23508,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -22913,7 +23550,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -22955,7 +23592,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -22970,6 +23607,48 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "29.0.13113456-rc1": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "ec2d8801e42009edf66be853c1bab9ba216378f9",
+            "size": 773995428,
+            "url": "https://dl.google.com/android/repository/android-ndk-r29-beta1-linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "485c42ff6a04ef0ec9612420b3226de443f46e7a",
+            "size": 1027792565,
+            "url": "https://dl.google.com/android/repository/android-ndk-r29-beta1-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "90347ffa01dd1833b9ff116865958976fd66c264",
+            "size": 821548547,
+            "url": "https://dl.google.com/android/repository/android-ndk-r29-beta1-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 29.0.13113456",
+        "last-available-day": 20174,
+        "license": "android-sdk-preview-license",
+        "name": "ndk",
+        "path": "ndk/29.0.13113456",
+        "revision": "29.0.13113456-rc1",
+        "revision-details": {
+          "major:0": "29",
+          "micro:2": "13113456",
+          "minor:1": "0",
+          "preview:3": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "ndk-bundle": {
@@ -23019,7 +23698,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23081,7 +23760,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23143,7 +23822,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23205,7 +23884,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -23268,7 +23947,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23330,7 +24009,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -23394,7 +24073,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -23458,7 +24137,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23520,7 +24199,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23568,7 +24247,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23617,7 +24296,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23665,7 +24344,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23721,7 +24400,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23777,7 +24456,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23832,7 +24511,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23888,7 +24567,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23943,7 +24622,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23998,7 +24677,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24053,7 +24732,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24109,7 +24788,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24164,7 +24843,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24219,7 +24898,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24275,7 +24954,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24331,7 +25010,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24387,7 +25066,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24647,7 +25326,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -24676,7 +25355,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -24715,7 +25394,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -24754,7 +25433,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -24793,7 +25472,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -24832,7 +25511,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -24871,7 +25550,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -24910,7 +25589,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -24949,7 +25628,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -24988,7 +25667,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -25027,7 +25706,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -25080,7 +25759,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -25120,7 +25799,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -25159,7 +25838,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -25198,7 +25877,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -25237,7 +25916,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -25276,7 +25955,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -25315,7 +25994,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -25354,7 +26033,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -25393,7 +26072,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -25432,7 +26111,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -25471,7 +26150,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -25524,7 +26203,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -25564,7 +26243,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -25603,7 +26282,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -25642,7 +26321,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -25681,7 +26360,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -25721,7 +26400,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -25756,7 +26435,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -25802,7 +26481,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -25835,7 +26514,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -25873,7 +26552,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext14",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext14",
@@ -25895,6 +26574,39 @@
           }
         }
       },
+      "36": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "all",
+            "sha1": "feed7041652a3744582bb233506013969dbadb46",
+            "size": 65749783,
+            "url": "https://dl.google.com/android/repository/platform-36_r01.zip"
+          }
+        ],
+        "displayName": "Android SDK Platform 36",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "platforms",
+        "path": "platforms/android-36",
+        "revision": "36",
+        "revision-details": {
+          "major:0": "1"
+        },
+        "type-details": {
+          "api-level:0": "36",
+          "base-extension:2": "true",
+          "element-attributes": {
+            "xsi:type": "ns11:platformDetailsType"
+          },
+          "extension-level:1": "17",
+          "layoutlib:3": {
+            "element-attributes": {
+              "api": "15"
+            }
+          }
+        }
+      },
       "4": {
         "archives": [
           {
@@ -25920,7 +26632,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -25974,7 +26686,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26028,7 +26740,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26068,7 +26780,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -26107,7 +26819,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -26146,7 +26858,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -26185,7 +26897,7 @@
           }
         ],
         "displayName": "Android SDK Platform Baklava",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-Baklava",
@@ -26250,7 +26962,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26404,7 +27116,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -26522,44 +27234,62 @@
             "sha1": "28dde025a70a0f4819cf195c1cb6e0e2b4bf4514",
             "size": 6059180,
             "url": "https://dl.google.com/android/repository/skiaparser-7083912-win.zip"
-          },
+          }
+        ],
+        "displayName": "Layout Inspector image server for API 29-30",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "skiaparser",
+        "path": "skiaparser/1",
+        "revision": "6",
+        "revision-details": {
+          "major:0": "6"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "7": {
+        "archives": [
           {
             "arch": "x64",
             "os": "linux",
-            "sha1": "0c0ba1581ecba105bd59b95c251f8a16a73e9555",
-            "size": 9057863,
-            "url": "https://dl.google.com/android/repository/skiaparser-12972467-linux-x64.zip"
+            "sha1": "bb1f92866924dc64e035516d36866f6d851c5f6d",
+            "size": 9075303,
+            "url": "https://dl.google.com/android/repository/skiaparser-13188227-linux-x64.zip"
           },
           {
             "arch": "x64",
             "os": "macosx",
-            "sha1": "7fa586b1b677db7f0af7104bb8b273bae1f05567",
-            "size": 2933880,
-            "url": "https://dl.google.com/android/repository/skiaparser-12972467-darwin-x64.zip"
+            "sha1": "a4a0037269a48d8eca8cdb8bc289e7b35b829b45",
+            "size": 2939258,
+            "url": "https://dl.google.com/android/repository/skiaparser-13188227-darwin-x64.zip"
           },
           {
             "arch": "aarch64",
             "os": "macosx",
-            "sha1": "b4c308feff96c9ef112dd8959ee9d1e78c12d89b",
-            "size": 2598977,
-            "url": "https://dl.google.com/android/repository/skiaparser-12972467-darwin-aarch64.zip"
+            "sha1": "44c55cb986abfb8d5dc2293db3a625b8d81dc1f6",
+            "size": 2601969,
+            "url": "https://dl.google.com/android/repository/skiaparser-13188227-darwin-aarch64.zip"
           },
           {
             "arch": "x64",
             "os": "windows",
-            "sha1": "6d65481e813ea9fa6447d8575b40f728bc252cd3",
-            "size": 2953603,
-            "url": "https://dl.google.com/android/repository/skiaparser-12972467-win-x64.zip"
+            "sha1": "9c47bdff5f0bb8947426d766d28b35a6f3bba988",
+            "size": 2956517,
+            "url": "https://dl.google.com/android/repository/skiaparser-13188227-win-x64.zip"
           }
         ],
-        "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20139,
+        "displayName": "Layout Inspector image server for API 31-36",
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "skiaparser",
-        "path": "skiaparser/1",
-        "revision": "6",
+        "path": "skiaparser/3",
+        "revision": "7",
         "revision-details": {
-          "major:0": "6"
+          "major:0": "7"
         },
         "type-details": {
           "element-attributes": {
@@ -26580,7 +27310,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -26610,7 +27340,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -26639,7 +27369,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -26668,7 +27398,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -26697,7 +27427,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -26726,7 +27456,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -26755,7 +27485,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -26784,7 +27514,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -26813,7 +27543,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -26842,7 +27572,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -26871,7 +27601,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -26900,7 +27630,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -26929,7 +27659,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -26958,7 +27688,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -26987,7 +27717,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -27016,7 +27746,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -27045,7 +27775,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -27074,7 +27804,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -27103,7 +27833,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -27132,7 +27862,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -27162,7 +27892,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -27192,7 +27922,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -27210,6 +27940,34 @@
           },
           "extension-level:2": "13"
         }
+      },
+      "36": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "all",
+            "sha1": "57b6cbc3acff91f6b1bc56f4083c9446052a9851",
+            "size": 51345538,
+            "url": "https://dl.google.com/android/repository/source-36_r01.zip"
+          }
+        ],
+        "displayName": "Sources for Android 36",
+        "last-available-day": 20174,
+        "license": "android-sdk-license",
+        "name": "sources",
+        "path": "sources/android-36",
+        "revision": "36",
+        "revision-details": {
+          "major:0": "1"
+        },
+        "type-details": {
+          "api-level:0": "36",
+          "base-extension:2": "true",
+          "element-attributes": {
+            "xsi:type": "ns11:sourceDetailsType"
+          },
+          "extension-level:1": "17"
+        }
       }
     },
     "tools": {
@@ -27261,7 +28019,7 @@
           }
         },
         "displayName": "Android SDK Tools",
-        "last-available-day": 20139,
+        "last-available-day": 20174,
         "license": "android-sdk-license",
         "name": "tools",
         "obsolete": "true",
