From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloomeetunes: 2.10.15 -> 2.11.2
Date: Thu, 06 Mar 2025 14:43:50 +0000
Message-ID: <387613.patch.5a1fdfaa7fe0@nixpkgs.nixlore.dev>
In-Reply-To: <387613@nixpkgs.nixlore.dev>
References: <387613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387613/commits/5a1fdfaa7fe093884d4ed360aed902148e6be902
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloomeetunes/package.nix      |  6 ++---
 .../by-name/bl/bloomeetunes/pubspec.lock.json | 24 +++++++++----------
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/bl/bloomeetunes/package.nix b/pkgs/by-name/bl/bloomeetunes/package.nix
index a01aafebc863..f73a6d05de66 100644
--- a/pkgs/by-name/bl/bloomeetunes/package.nix
+++ b/pkgs/by-name/bl/bloomeetunes/package.nix
@@ -10,13 +10,13 @@
 
 flutter324.buildFlutterApplication rec {
   pname = "bloomeetunes";
-  version = "2.10.15";
+  version = "2.11.2";
 
   src = fetchFromGitHub {
     owner = "HemantKArya";
     repo = "BloomeeTunes";
-    tag = "v${version}+162";
-    hash = "sha256-o26HB2eFXXiovg+X5hNIRRStJBGNEFTF9Um/8AKlKww=";
+    tag = "v${version}+167";
+    hash = "sha256-Fv8yoTybXopSzyAEAaSPZjChq9eDaPJDdQ0B8kYcBWw=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
index 1a69512ace50..eef2920f2675 100644
--- a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
+++ b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
@@ -918,16 +918,6 @@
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
@@ -1038,6 +1028,16 @@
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
@@ -1918,11 +1918,11 @@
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
