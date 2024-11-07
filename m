From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] venera: 1.0.6 -> 1.0.7
Date: Thu, 07 Nov 2024 03:50:29 +0000
Message-ID: <354133.patch.35f257b7bae9@nixpkgs.nixlore.dev>
In-Reply-To: <354133@nixpkgs.nixlore.dev>
References: <354133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354133/commits/35f257b7bae97ed900cc95b77c291649dbf0d74e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venera/package.nix       |  5 +++--
 pkgs/by-name/ve/venera/pubspec.lock.json | 23 +++++++++++++++++------
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ve/venera/package.nix b/pkgs/by-name/ve/venera/package.nix
index 0716809a56fc..57e4971195b9 100644
--- a/pkgs/by-name/ve/venera/package.nix
+++ b/pkgs/by-name/ve/venera/package.nix
@@ -9,13 +9,13 @@
 }:
 flutter.buildFlutterApplication rec {
   pname = "venera";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "venera-app";
     repo = "venera";
     rev = "refs/tags/v${version}";
-    hash = "sha256-W1ZUfXSCEwjVS8bl5kBWJzJiKCzoUwC7Zl1UK6VWAFM=";
+    hash = "sha256-+z0OXWC3Qfyjukv9TT+pHfjRKvSvJKAd0SqMWgaMtZE=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
@@ -29,6 +29,7 @@ flutter.buildFlutterApplication rec {
     scrollable_positioned_list = "sha256-6XmBlNxE7DEqY2LsEFtVrshn2Xt55XnmaiTq+tiPInA=";
     zip_flutter = "sha256-104/tGShkLAOYw9dC/yrt/qnm0NZ+Jk7nkbt3lPcYA8=";
     webdav_client = "sha256-Dz/4qW+cYGyNtK8S/abFslwQNroidgrHl7oJw3uXIqM=";
+    flutter_saf = "sha256-O0f+ItlQJyNn5d6tozStrxg7ntQFxU033AI3Aw2x8G0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ve/venera/pubspec.lock.json b/pkgs/by-name/ve/venera/pubspec.lock.json
index b7220527baf4..96b529c9a707 100644
--- a/pkgs/by-name/ve/venera/pubspec.lock.json
+++ b/pkgs/by-name/ve/venera/pubspec.lock.json
@@ -484,6 +484,17 @@
       "source": "hosted",
       "version": "2.5.1"
     },
+    "flutter_saf": {
+      "dependency": "direct main",
+      "description": {
+        "path": ".",
+        "ref": "829a566b738a26ea98e523807f49838e21308543",
+        "resolved-ref": "829a566b738a26ea98e523807f49838e21308543",
+        "url": "https://github.com/pkuislm/flutter_saf.git"
+      },
+      "source": "git",
+      "version": "0.0.1"
+    },
     "flutter_test": {
       "dependency": "direct dev",
       "description": "flutter",
@@ -742,11 +753,11 @@
       "dependency": "direct main",
       "description": {
         "name": "mime",
-        "sha256": "801fd0b26f14a4a58ccb09d5892c3fbdeff209594300a542492cf13fba9d247a",
+        "sha256": "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.6"
+      "version": "2.0.0"
     },
     "mime_type": {
       "dependency": "transitive",
@@ -954,21 +965,21 @@
       "dependency": "direct main",
       "description": {
         "name": "share_plus",
-        "sha256": "468c43f285207c84bcabf5737f33b914ceb8eb38398b91e5e3ad1698d1b72a52",
+        "sha256": "9c9bafd4060728d7cdb2464c341743adbd79d327cb067ec7afb64583540b47c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.2"
+      "version": "10.1.2"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "share_plus_platform_interface",
-        "sha256": "6ababf341050edff57da8b6990f11f4e99eaba837865e2e6defe16d039619db5",
+        "sha256": "c57c0bbfec7142e3a0f55633be504b796af72e60e3c791b44d5a017b985f7a48",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.0"
+      "version": "5.0.1"
     },
     "sky_engine": {
       "dependency": "transitive",
