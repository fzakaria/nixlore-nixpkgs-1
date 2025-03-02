From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloomeetunes: 2.10.15 -> 2.11.3
Date: Sun, 02 Mar 2025 00:32:35 +0000
Message-ID: <386265.patch.06b27fc666d1@nixpkgs.nixlore.dev>
In-Reply-To: <386265@nixpkgs.nixlore.dev>
References: <386265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386265/commits/06b27fc666d118fb72f12eff511bcd7527909409
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloomeetunes/package.nix      |  6 +-
 .../by-name/bl/bloomeetunes/pubspec.lock.json | 62 ++++++++++++-------
 2 files changed, 44 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/bl/bloomeetunes/package.nix b/pkgs/by-name/bl/bloomeetunes/package.nix
index a01aafebc863..292a231e09f5 100644
--- a/pkgs/by-name/bl/bloomeetunes/package.nix
+++ b/pkgs/by-name/bl/bloomeetunes/package.nix
@@ -10,13 +10,13 @@
 
 flutter324.buildFlutterApplication rec {
   pname = "bloomeetunes";
-  version = "2.10.15";
+  version = "2.11.3";
 
   src = fetchFromGitHub {
     owner = "HemantKArya";
     repo = "BloomeeTunes";
-    tag = "v${version}+162";
-    hash = "sha256-o26HB2eFXXiovg+X5hNIRRStJBGNEFTF9Um/8AKlKww=";
+    tag = "v${version}+168";
+    hash = "sha256-ySx4bwfcJHMP/GFtZGm/gdig4lw42SsdcMsdsAE6pTE=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
index 1a69512ace50..9dad957dc7cc 100644
--- a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
+++ b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
@@ -124,11 +124,11 @@
       "dependency": "transitive",
       "description": {
         "name": "bloc",
-        "sha256": "106842ad6569f0b60297619e9e0b1885c2fb9bf84812935490e6c5275777804e",
+        "sha256": "52c10575f4445c61dd9e0cafcc6356fdd827c4c64dd7945ef3c4105f6b6ac189",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.1.4"
+      "version": "9.0.0"
     },
     "boolean_selector": {
       "dependency": "transitive",
@@ -400,6 +400,26 @@
       "source": "hosted",
       "version": "1.0.2"
     },
+    "dart_discord_rpc": {
+      "dependency": "direct main",
+      "description": {
+        "name": "dart_discord_rpc",
+        "sha256": "c5c6204198a8e10146efb98e6c85fd9374c3576ce4a3c92ade5544c871e7ec87",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2"
+    },
+    "dart_discord_rpc_ffi": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dart_discord_rpc_ffi",
+        "sha256": "0a6f86dc1412ea1798c8ded68541d21460f3d62c316ff6134ba0caadd93048e1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2"
+    },
     "dart_style": {
       "dependency": "transitive",
       "description": {
@@ -511,14 +531,14 @@
       "version": "1.3.1"
     },
     "ffi": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "ffi",
-        "sha256": "16ed7b077ef01ad6170a3d0c57caa4a112a38d7a2ed5602e0aca9ca6f3d98da6",
+        "sha256": "13a6ccf6a459a125b3fcdb6ec73bd5ff90822e071207c663bfd1f70062d51d18",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "1.2.1"
     },
     "file": {
       "dependency": "transitive",
@@ -560,11 +580,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_bloc",
-        "sha256": "b594505eac31a0518bdcb4b5b79573b8d9117b193cc80cc12e17d639b10aa27a",
+        "sha256": "153856bdaac302bbdc58a1d1403d50c40557254aa05eaeed40515d88a25a526b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.1.6"
+      "version": "9.0.0"
     },
     "flutter_cache_manager": {
       "dependency": "transitive",
@@ -702,11 +722,11 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "e1a30a66d734f9e498b1b6522d6a75ded28242bad2359a9158df38a1c30bcf1f",
+        "sha256": "f02fd7d2a4dc512fec615529824fdd217fecb3a3d3de68360293a551f21634b3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.2.0"
+      "version": "14.8.1"
     },
     "google_nav_bar": {
       "dependency": "direct main",
@@ -918,16 +938,6 @@
       "source": "hosted",
       "version": "0.4.11"
     },
-    "just_audio_windows": {
-      "dependency": "direct main",
-      "description": {
-        "name": "just_audio_windows",
-        "sha256": "b1ba5305d841c0e3883644e20fc11aaa23f28cfdd43ec20236d1e119a402ef29",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.2"
-    },
     "leak_tracker": {
       "dependency": "transitive",
       "description": {
@@ -1038,6 +1048,16 @@
       "source": "hosted",
       "version": "1.1.3"
     },
+    "media_kit_libs_windows_audio": {
+      "dependency": "direct main",
+      "description": {
+        "name": "media_kit_libs_windows_audio",
+        "sha256": "c2fd558cc87b9d89a801141fcdffe02e338a3b21a41a18fbd63d5b221a1b8e53",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.9"
+    },
     "meta": {
       "dependency": "transitive",
       "description": {
@@ -1918,11 +1938,11 @@
       "dependency": "direct main",
       "description": {
         "name": "youtube_explode_dart",
-        "sha256": "51ca5b2c03bf56060143d4f87df90ec3227592d7ae8a8003532533ae019d4291",
+        "sha256": "9f044feb602659392a7c7a160e74d373671c959373a199658d687fe18ba1ab07",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.6"
+      "version": "2.3.9"
     }
   },
   "sdks": {
