From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] warp-terminal: 0.2024.12.10.15.55.stable_04 -> 0.2024.12.18.08.02.stable_03 (#366843)
Date: Fri, 07 Feb 2025 18:16:35 +0000
Message-ID: <380161.patch.7132d5b4577b@nixpkgs.nixlore.dev>
In-Reply-To: <380161@nixpkgs.nixlore.dev>
References: <380161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380161/commits/7132d5b4577bbca41045c14209be81c6bcb69730
X-GitHub-Login: nickpnevmati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63d59f32e7ead6c020a18acab1e8f33a7940c21b)
---
 pkgs/by-name/wa/warp-terminal/package.nix   |  2 ++
 pkgs/by-name/wa/warp-terminal/versions.json | 12 ++++++------
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 41d4a1cbe2e6..7aebef84c432 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   undmg,
   zstd,
+  alsa-lib,
   curl,
   fontconfig,
   libglvnd,
@@ -48,6 +49,7 @@ let
     ];
 
     buildInputs = [
+      alsa-lib # libasound.so.2
       curl
       fontconfig
       (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
diff --git a/pkgs/by-name/wa/warp-terminal/versions.json b/pkgs/by-name/wa/warp-terminal/versions.json
index 11b48e1fd5a4..bc2650a06601 100644
--- a/pkgs/by-name/wa/warp-terminal/versions.json
+++ b/pkgs/by-name/wa/warp-terminal/versions.json
@@ -1,14 +1,14 @@
 {
   "darwin": {
-    "hash": "sha256-NK9/YhnEWdoxF8fkGJvYVFCsNh0XPSheXbw89wNkaio=",
-    "version": "0.2024.12.10.15.55.stable_04"
+    "hash": "sha256-CrRt7fLoZ9LR3fD7xXBzlRFf4CAjQjokU5UaHNJnVNA=",
+    "version": "0.2024.12.18.08.02.stable_03"
   },
   "linux_x86_64": {
-    "hash": "sha256-wAzPAaigjaHl5JhuS92rkHXLZRAQtq7p8IB67sqPDlY=",
-    "version": "0.2024.12.10.15.55.stable_04"
+    "hash": "sha256-0A9EPkDp77tpfrRuXV2rVPaXMYbY7erbKBd6IT9CTFQ=",
+    "version": "0.2024.12.18.08.02.stable_03"
   },
   "linux_aarch64": {
-    "hash": "sha256-GbirEK2Jhfunj9ORWp5uW/QHUzSnJRQRh1ezApr1p00=",
-    "version": "0.2024.12.10.15.55.stable_04"
+    "hash": "sha256-IlqpK8IbtSMKGNspKj2Rq2Jzlyc7RYcfRaoYY9Akhdk=",
+    "version": "0.2024.12.18.08.02.stable_03"
   }
 }
