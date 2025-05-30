From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] electron-source.electron_36: 36.2.0 -> 36.3.2
Date: Fri, 30 May 2025 11:20:12 +0000
Message-ID: <412314.patch.ebcbc967f63c@nixpkgs.nixlore.dev>
In-Reply-To: <412314@nixpkgs.nixlore.dev>
References: <412314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412314/commits/ebcbc967f63c57f56ae03e2fb47aab7f869c4e85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.3.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.2.0...v36.3.2

(cherry picked from commit 3d418677462fcbeb2b62f5b9568da94e629cb4c9)
---
 pkgs/development/tools/electron/info.json | 42 +++++++++++------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 791c226661c3..f181728bc62c 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2586,7 +2586,7 @@
         "version": "35.5.0"
     },
     "36": {
-        "chrome": "136.0.7103.49",
+        "chrome": "136.0.7103.115",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2596,15 +2596,15 @@
                     "version": "2025-03-24"
                 }
             },
-            "version": "136.0.7103.49"
+            "version": "136.0.7103.115"
         },
         "chromium_npm_hash": "sha256-QRjk9X4rJW3ofizK33R4T1qym1riqcnpBhDF+FfNZLo=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-7ykQd8jKE9aVfTBPrJnOGHQYhmm+gJoMX7kET7eYFXM=",
+                    "hash": "sha256-yUWNV65TshvAMaz1kGOUQuy+J5vXPryjisGN3MxTU9Q=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "136.0.7103.49",
+                    "tag": "136.0.7103.115",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2643,10 +2643,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-mErVGqPBvplWEEOnEFnEdxDU34jc5YECLj18rU7E/XM=",
+                    "hash": "sha256-bMQJfOkWRFE7Qg4kHiwkNcuXOSWU0EzEGSo8U1SuGTQ=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.2.0"
+                    "tag": "v36.3.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2684,8 +2684,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-+Cgf3OocFbD2rL4izA/0Z0qjWQiIUwiTW/z0cW0pGb0=",
-                    "rev": "ecc378cc61109732d174d6542c41fd523c331b13",
+                    "hash": "sha256-bIpN9lehrKpJYBKLeo8Szz0/aVe7NU2Eo2NIO5dAZ9w=",
+                    "rev": "fa40b7c586fd2da9fd7e5c4d893ecb1334553b9e",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2940,8 +2940,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-BHD/XVQquh9/cr+Kv43lKGFReHy4YbQIAJq5792+4Sw=",
-                    "rev": "e793e21a020b53a66ae13ef8673f80b8e8a73746",
+                    "hash": "sha256-hEksLeJli/1TNNrDcUjv19cpyIJph6kfriNfe7FWO0U=",
+                    "rev": "4a53cbe7a1270c91ec60903ee792de658453becb",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2972,10 +2972,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-KXhkO1qKbf7/KktyLQcPGEzcIErsIKAUE89oGTP2mbI=",
+                    "hash": "sha256-fGfV1IkJoAMQC49vZPgmoYW6OznOCJ4IIUNUiyLjIKE=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.15.0"
+                    "tag": "v22.15.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3567,8 +3567,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-LQDs+V7XFK+XcySrr53WZVX6DhyJypePBc/B8FDh5Gw=",
-                    "rev": "8b7f0fd0f95b97d863da34ccfa52a0f931cbd13f",
+                    "hash": "sha256-ei95CJRfNPrsYt8XcDi7Pnl5dGiJu3qs7R4rAcZ24Uc=",
+                    "rev": "bcce46ca33b67cc302dd53927a63013b8f53bf73",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3655,8 +3655,8 @@
             },
             "src/third_party/sqlite/src": {
                 "args": {
-                    "hash": "sha256-ltl3OTk/wZPSj3yYthNlKd3mBxef6l5uW6UYTwebNek=",
-                    "rev": "567495a62a62dc013888500526e82837d727fe01",
+                    "hash": "sha256-1vAGAF3idxgHGaqb5gT5k3KIGC2H3gqC3RTVU2ZRf4A=",
+                    "rev": "8a22b25ad7244abaf07e372cc6dc97e041d663a9",
                     "url": "https://chromium.googlesource.com/chromium/deps/sqlite.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3898,16 +3898,16 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-Gc7huCu+d5XBwI420V1nutKeJpqBfvJ6fhh5zpRtMw4=",
-                    "rev": "b6178615ecae6d84b347cb7a1812cad9afca51f2",
+                    "hash": "sha256-Fi4pl6xSXkHF4XaQNfNzULVjQZSzDfaHFIyIxH103go=",
+                    "rev": "5297e56d91816747d539abca52b578e5832135f0",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "195amc05nj4p1x0mqi04m3qgw15k7fj62lw0xbrjz5iyjdyrdxan",
+        "electron_yarn_hash": "10n86jnzcq8kh0nk29ljw9wi1fgj13f07h92b009i1dryagliyrs",
         "modules": "135",
-        "node": "22.15.0",
-        "version": "36.2.0"
+        "node": "22.15.1",
+        "version": "36.3.2"
     }
 }
