From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] venera: 1.4.0 -> 1.4.2
Date: Thu, 01 May 2025 02:24:16 +0000
Message-ID: <403200.patch.7f95df54fdfa@nixpkgs.nixlore.dev>
In-Reply-To: <403200@nixpkgs.nixlore.dev>
References: <403200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403200/commits/7f95df54fdfafa93275ff20a38c8c1f3ac0bd1af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venera/package.nix       |  4 +-
 pkgs/by-name/ve/venera/pubspec.lock.json | 64 ++++++++++++------------
 2 files changed, 34 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ve/venera/package.nix b/pkgs/by-name/ve/venera/package.nix
index 8f2fa7bc72c9..8977b4aaf74e 100644
--- a/pkgs/by-name/ve/venera/package.nix
+++ b/pkgs/by-name/ve/venera/package.nix
@@ -14,13 +14,13 @@
 
 flutter329.buildFlutterApplication rec {
   pname = "venera";
-  version = "1.4.0";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "venera-app";
     repo = "venera";
     tag = "v${version}";
-    hash = "sha256-kjSjXIeQh+XT9J3qmmwNw75462VGfdykUZ4XeWphVH8=";
+    hash = "sha256-YiiR4CvOOzsFiSZ2VDVwibhimVwUJDkEu+TXWmf3/S0=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/ve/venera/pubspec.lock.json b/pkgs/by-name/ve/venera/pubspec.lock.json
index b822fa939f77..dc982097da9b 100644
--- a/pkgs/by-name/ve/venera/pubspec.lock.json
+++ b/pkgs/by-name/ve/venera/pubspec.lock.json
@@ -54,11 +54,11 @@
       "dependency": "transitive",
       "description": {
         "name": "async",
-        "sha256": "758e6d74e971c3e5aceb4110bfd6698efc7f501675bcfe0c775459a8140750eb",
+        "sha256": "d2872f9c19731c2e5f10444b14686eb7cc85c76274bd6c16e1816bff9a3bab63",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.13.0"
+      "version": "2.12.0"
     },
     "battery_plus": {
       "dependency": "direct main",
@@ -225,11 +225,11 @@
       "dependency": "transitive",
       "description": {
         "name": "fake_async",
-        "sha256": "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44",
+        "sha256": "6a95e56b2449df2273fd8c45a662d6947ce1ebb7aafe80e550a3f68297f3cacc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.3"
+      "version": "1.3.2"
     },
     "ffi": {
       "dependency": "transitive",
@@ -382,9 +382,9 @@
       "dependency": "direct main",
       "description": {
         "path": "flutter_inappwebview",
-        "ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "resolved-ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "url": "https://github.com/pichillilorenzo/flutter_inappwebview"
+        "ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "resolved-ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "url": "https://github.com/venera-app/flutter_inappwebview"
       },
       "source": "git",
       "version": "6.2.0-beta.3"
@@ -393,9 +393,9 @@
       "dependency": "transitive",
       "description": {
         "path": "flutter_inappwebview_android",
-        "ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "resolved-ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "url": "https://github.com/pichillilorenzo/flutter_inappwebview"
+        "ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "resolved-ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "url": "https://github.com/venera-app/flutter_inappwebview"
       },
       "source": "git",
       "version": "1.2.0-beta.3"
@@ -414,9 +414,9 @@
       "dependency": "transitive",
       "description": {
         "path": "flutter_inappwebview_ios",
-        "ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "resolved-ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "url": "https://github.com/pichillilorenzo/flutter_inappwebview"
+        "ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "resolved-ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "url": "https://github.com/venera-app/flutter_inappwebview"
       },
       "source": "git",
       "version": "1.2.0-beta.3"
@@ -425,9 +425,9 @@
       "dependency": "transitive",
       "description": {
         "path": "flutter_inappwebview_macos",
-        "ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "resolved-ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "url": "https://github.com/pichillilorenzo/flutter_inappwebview"
+        "ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "resolved-ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "url": "https://github.com/venera-app/flutter_inappwebview"
       },
       "source": "git",
       "version": "1.2.0-beta.3"
@@ -436,9 +436,9 @@
       "dependency": "transitive",
       "description": {
         "path": "flutter_inappwebview_platform_interface",
-        "ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "resolved-ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "url": "https://github.com/pichillilorenzo/flutter_inappwebview"
+        "ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "resolved-ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "url": "https://github.com/venera-app/flutter_inappwebview"
       },
       "source": "git",
       "version": "1.4.0-beta.3"
@@ -447,9 +447,9 @@
       "dependency": "transitive",
       "description": {
         "path": "flutter_inappwebview_web",
-        "ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "resolved-ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "url": "https://github.com/pichillilorenzo/flutter_inappwebview"
+        "ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "resolved-ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "url": "https://github.com/venera-app/flutter_inappwebview"
       },
       "source": "git",
       "version": "1.2.0-beta.3"
@@ -458,9 +458,9 @@
       "dependency": "transitive",
       "description": {
         "path": "flutter_inappwebview_windows",
-        "ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "resolved-ref": "0aaf7a0bfc01d61a4d1453cefb57fb6783b6e676",
-        "url": "https://github.com/pichillilorenzo/flutter_inappwebview"
+        "ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "resolved-ref": "3ef899b3db57c911b080979f1392253b835f98ab",
+        "url": "https://github.com/venera-app/flutter_inappwebview"
       },
       "source": "git",
       "version": "0.7.0-beta.3"
@@ -639,11 +639,11 @@
       "dependency": "direct main",
       "description": {
         "name": "intl",
-        "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
+        "sha256": "d6f56758b7d3014a48af9701c085700aac781a92a87a62b1333b46d8879661cf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.20.2"
+      "version": "0.19.0"
     },
     "io": {
       "dependency": "transitive",
@@ -669,11 +669,11 @@
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker",
-        "sha256": "6bb818ecbdffe216e81182c2f0714a2e62b593f4a4f13098713ff1685dfb6ab0",
+        "sha256": "c35baad643ba394b40aac41080300150a4f08fd0fd6a10378f8f7c6bc161acec",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.9"
+      "version": "10.0.8"
     },
     "leak_tracker_flutter_testing": {
       "dependency": "transitive",
@@ -1279,11 +1279,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vm_service",
-        "sha256": "ddfa8d30d89985b96407efce8acbdd124701f96741f2d981ca860662f1c0dc02",
+        "sha256": "0968250880a6c5fe7edc067ed0a13d4bae1577fe2771dcf3010d52c4a9d3ca14",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "15.0.0"
+      "version": "14.3.1"
     },
     "web": {
       "dependency": "transitive",
@@ -1369,6 +1369,6 @@
   },
   "sdks": {
     "dart": ">=3.7.0 <4.0.0",
-    "flutter": ">=3.29.2"
+    "flutter": ">=3.29.3"
   }
 }
