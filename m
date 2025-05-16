From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.6.9 -> 1.7.1
Date: Fri, 16 May 2025 19:37:56 +0000
Message-ID: <407716.patch.24af210b6ec4@nixpkgs.nixlore.dev>
In-Reply-To: <407716@nixpkgs.nixlore.dev>
References: <407716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407716/commits/24af210b6ec47d1447308c88a1416546d71e72e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/package.nix       |  4 ++--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 24 ++++++++++++------------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index fde6c512a119..f80ae1d1fb75 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -20,13 +20,13 @@
 
 flutter329.buildFlutterApplication rec {
   pname = "kazumi";
-  version = "1.6.9";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-mqsXbMde6MYNWrtO6lZ/xP54I+4pwZwuqo9ODHKyiog=";
+    hash = "sha256-S/+QHs4yy0TS5tBaRtqAjvyxpIPhv1MGrvjfFreKQk8=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index ce0571d5bfc5..05bdd337cdce 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -936,7 +936,7 @@
       "description": {
         "path": "media_kit",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -947,7 +947,7 @@
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -958,7 +958,7 @@
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -969,7 +969,7 @@
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -980,7 +980,7 @@
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -991,7 +991,7 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1002,7 +1002,7 @@
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1013,7 +1013,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "main",
-        "resolved-ref": "aef901f6abc9192aa74bf05036c2f520cebf3259",
+        "resolved-ref": "262b35746d9900a49275738385ecc5f783f42764",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1879,21 +1879,21 @@
       "dependency": "transitive",
       "description": {
         "name": "wakelock_plus",
-        "sha256": "b90fbcc8d7bdf3b883ea9706d9d76b9978cb1dfa4351fcc8014d6ec31a493354",
+        "sha256": "a474e314c3e8fb5adef1f9ae2d247e57467ad557fa7483a2b895bc1b421c5678",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.11"
+      "version": "1.3.2"
     },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "wakelock_plus_platform_interface",
-        "sha256": "70e780bc99796e1db82fe764b1e7dcb89a86f1e5b3afb1db354de50f2e41eb7a",
+        "sha256": "e10444072e50dbc4999d7316fd303f7ea53d31c824aa5eb05d7ccbdd98985207",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.2"
+      "version": "1.2.3"
     },
     "watcher": {
       "dependency": "transitive",
