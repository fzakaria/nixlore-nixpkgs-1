From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harmony-music: 1.11.2 -> 1.12.0
Date: Sat, 10 May 2025 06:34:25 +0000
Message-ID: <405798.patch.afd8ea80b884@nixpkgs.nixlore.dev>
In-Reply-To: <405798@nixpkgs.nixlore.dev>
References: <405798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405798/commits/afd8ea80b8841e8f27569cfcda682cff954ebb2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmony-music/package.nix       | 4 ++--
 pkgs/by-name/ha/harmony-music/pubspec.lock.json | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/harmony-music/package.nix b/pkgs/by-name/ha/harmony-music/package.nix
index 6542d3ac9b03..4836e427afe9 100644
--- a/pkgs/by-name/ha/harmony-music/package.nix
+++ b/pkgs/by-name/ha/harmony-music/package.nix
@@ -17,13 +17,13 @@
 
 flutter324.buildFlutterApplication rec {
   pname = "harmony-music";
-  version = "1.11.2";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "anandnet";
     repo = "Harmony-Music";
     tag = "v${version}";
-    hash = "sha256-oLtdQWjBM2gRxBJzO++hoXeyvcALu6R4eA7nswQpuqw=";
+    hash = "sha256-czXtJeMcwYD0iBmYNhicywTPSnsW1Y2Yl3T2YS3uuWo=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/ha/harmony-music/pubspec.lock.json b/pkgs/by-name/ha/harmony-music/pubspec.lock.json
index 589f809250c6..c1cd95ca04e3 100644
--- a/pkgs/by-name/ha/harmony-music/pubspec.lock.json
+++ b/pkgs/by-name/ha/harmony-music/pubspec.lock.json
@@ -642,8 +642,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "06de226da469f5c55dd780b215bcc45a0d6269fb",
-        "resolved-ref": "06de226da469f5c55dd780b215bcc45a0d6269fb",
+        "ref": "3738e6bcc07e289ff9621cf2514f1906c99de9aa",
+        "resolved-ref": "3738e6bcc07e289ff9621cf2514f1906c99de9aa",
         "url": "https://github.com/anandnet/just_audio_media_kit.git"
       },
       "source": "git",
