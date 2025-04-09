From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneanime: 1.3.9 -> 1.4.0
Date: Wed, 09 Apr 2025 22:11:09 +0000
Message-ID: <397504.patch.c6091599d447@nixpkgs.nixlore.dev>
In-Reply-To: <397504@nixpkgs.nixlore.dev>
References: <397504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397504/commits/c6091599d447d0f54101303bda11dacbadbb4886
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneanime/package.nix       |  4 ++--
 pkgs/by-name/on/oneanime/pubspec.lock.json | 26 +++++++++++-----------
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index bb60b17aa484..9a01cf6c8344 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -60,13 +60,13 @@ let
 in
 flutter329.buildFlutterApplication rec {
   pname = "oneanime";
-  version = "1.3.9";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "oneAnime";
     tag = version;
-    hash = "sha256-7W+/Au3NJLO6lv8AZ0T+vs9bb+qgUV0Sz4qZSl7gR6c=";
+    hash = "sha256-1rNnJF16YEj6akq4jtIzI2skl/qxYgi/VQSeo1J87JM=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/on/oneanime/pubspec.lock.json b/pkgs/by-name/on/oneanime/pubspec.lock.json
index f866afae398f..47aa1d0581f0 100644
--- a/pkgs/by-name/on/oneanime/pubspec.lock.json
+++ b/pkgs/by-name/on/oneanime/pubspec.lock.json
@@ -180,11 +180,11 @@
       "dependency": "direct main",
       "description": {
         "name": "canvas_danmaku",
-        "sha256": "a6761973c72328c3872fa288d0a943bf3675238a30913cf9cd0155d9b7cea9ca",
+        "sha256": "98fd90f257ffe93bd6a0bd857d92f40172767fc77ffb48b2379ac692e62150eb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.6"
+      "version": "0.2.7"
     },
     "characters": {
       "dependency": "transitive",
@@ -806,7 +806,7 @@
       "description": {
         "path": "media_kit",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -817,7 +817,7 @@
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -828,7 +828,7 @@
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -839,7 +839,7 @@
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -850,7 +850,7 @@
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -861,7 +861,7 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -872,7 +872,7 @@
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -883,7 +883,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "main",
-        "resolved-ref": "d8eb365f7e957020f68309214e142fc527b855c7",
+        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1699,11 +1699,11 @@
       "dependency": "transitive",
       "description": {
         "name": "wakelock_plus",
-        "sha256": "36c88af0b930121941345306d259ec4cc4ecca3b151c02e3a9e71aede83c615e",
+        "sha256": "b90fbcc8d7bdf3b883ea9706d9d76b9978cb1dfa4351fcc8014d6ec31a493354",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.10"
+      "version": "1.2.11"
     },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
@@ -1828,6 +1828,6 @@
   },
   "sdks": {
     "dart": ">=3.7.0 <4.0.0",
-    "flutter": ">=3.29.1"
+    "flutter": ">=3.29.2"
   }
 }
