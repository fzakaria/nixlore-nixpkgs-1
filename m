From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxypin: 1.1.8 -> 1.1.9
Date: Sat, 17 May 2025 19:28:26 +0000
Message-ID: <408104.patch.eea6cf304007@nixpkgs.nixlore.dev>
In-Reply-To: <408104@nixpkgs.nixlore.dev>
References: <408104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408104/commits/eea6cf304007fa52212d9bac99228ba853dddc7b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxypin/package.nix       |   4 +-
 pkgs/by-name/pr/proxypin/pubspec.lock.json | 108 ++++++++++++++++++---
 2 files changed, 96 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pr/proxypin/package.nix b/pkgs/by-name/pr/proxypin/package.nix
index 9477c9d7c671..3318ff99ea94 100644
--- a/pkgs/by-name/pr/proxypin/package.nix
+++ b/pkgs/by-name/pr/proxypin/package.nix
@@ -7,13 +7,13 @@
 
 flutter329.buildFlutterApplication rec {
   pname = "proxypin";
-  version = "1.1.8";
+  version = "1.1.9";
 
   src = fetchFromGitHub {
     owner = "wanghongenpin";
     repo = "proxypin";
     tag = "v${version}";
-    hash = "sha256-SLAm/Ab6/LgDFV/bUdBOTdNBFFh4+F+OrYFxjv5X3wo=";
+    hash = "sha256-yYZUXgWM7e1+TUvOid1X3WXlAGbUzDHrMXptPXKhuA8=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/pr/proxypin/pubspec.lock.json b/pkgs/by-name/pr/proxypin/pubspec.lock.json
index 61fe885f77e7..93f5bb12823d 100644
--- a/pkgs/by-name/pr/proxypin/pubspec.lock.json
+++ b/pkgs/by-name/pr/proxypin/pubspec.lock.json
@@ -145,11 +145,11 @@
       "dependency": "direct main",
       "description": {
         "name": "device_info_plus",
-        "sha256": "306b78788d1bb569edb7c55d622953c2414ca12445b41c9117963e03afc5c513",
+        "sha256": "0c6396126421b590089447154c5f98a5de423b70cfb15b1578fd018843ee6f53",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.3.3"
+      "version": "11.4.0"
     },
     "device_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -205,11 +205,11 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "8986dec4581b4bcd4b6df5d75a2ea0bede3db802f500635d05fa8be298f9467f",
+        "sha256": "77f8e81d22d2a07d0dee2c62e1dda71dc1da73bf43bb2d45af09727406167964",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.1.2"
+      "version": "10.1.9"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -350,11 +350,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http",
-        "sha256": "fe7ab022b76f3034adc518fb6ea04a82387620e19977665ea18d30a1cf43442f",
+        "sha256": "2c11f3f94c687ee9bad77c171151672986360b2b001d109814ee7140b2cf261b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.0"
+      "version": "1.4.0"
     },
     "http_parser": {
       "dependency": "transitive",
@@ -600,21 +600,21 @@
       "dependency": "direct main",
       "description": {
         "name": "permission_handler",
-        "sha256": "59adad729136f01ea9e35a48f5d1395e25cba6cea552249ddbe9cf950f5d7849",
+        "sha256": "2d070d8684b68efb580a5997eb62f675e8a885ef0be6e754fb9ef489c177470f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.4.0"
+      "version": "12.0.0+1"
     },
     "permission_handler_android": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_android",
-        "sha256": "d3971dcdd76182a0c198c096b5db2f0884b0d4196723d21a866fc4cdea057ebc",
+        "sha256": "1e3bc410ca1bf84662104b100eb126e066cb55791b7451307f9708d4007350e6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.1.0"
+      "version": "13.0.1"
     },
     "permission_handler_apple": {
       "dependency": "transitive",
@@ -1046,11 +1046,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_web",
-        "sha256": "3ba963161bd0fe395917ba881d320b9c4f6dd3c4a233da62ab18a5025c85f1e9",
+        "sha256": "4bd2b7b4dc4d4d0b94e5babfffbca8eac1a126c7f3d6ecbc1a11013faa3abba2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.0"
+      "version": "2.4.1"
     },
     "url_launcher_windows": {
       "dependency": "transitive",
@@ -1116,11 +1116,11 @@
       "dependency": "transitive",
       "description": {
         "name": "win32",
-        "sha256": "dc6ecaa00a7c708e5b4d10ee7bec8c270e9276dfcab1783f57e9962d7884305f",
+        "sha256": "329edf97fdd893e0f1e3b9e88d6a0e627128cc17cc316a8d67fda8f1451178ba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.12.0"
+      "version": "5.13.0"
     },
     "win32_registry": {
       "dependency": "transitive",
@@ -1171,6 +1171,86 @@
       },
       "source": "hosted",
       "version": "1.1.0"
+    },
+    "zstandard": {
+      "dependency": "direct main",
+      "description": {
+        "name": "zstandard",
+        "sha256": "f1635a33fedc97ea4140fb7f41ae0f591f23c171079ed1054a2a99423bbb21cd",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
+    },
+    "zstandard_android": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zstandard_android",
+        "sha256": "e345f280c23fa6d679797a7c5ad93862f02109ee3039b27262a82af574abae23",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
+    },
+    "zstandard_ios": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zstandard_ios",
+        "sha256": "824319352d9a88259e43a8e344b9ef4db54cf09cd6053792563a8ad9257e38f9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
+    },
+    "zstandard_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zstandard_linux",
+        "sha256": "65bf0d25e7e930866615b9a22c16ad36603b6800f8030fcd5538b2f1ce8c6ac0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
+    },
+    "zstandard_macos": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zstandard_macos",
+        "sha256": "876a9eaacbf4a94392e8514b56305c1b6bea042dd17891e7527a7c859a3ab984",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
+    },
+    "zstandard_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zstandard_platform_interface",
+        "sha256": "0b82c4a43552eccc92033a6504ab2ac442d9456f20132b08296bafd41a807e2f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
+    },
+    "zstandard_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zstandard_web",
+        "sha256": "a72a265fd5f1092ff916e49fa7669c306dbaf161454780d446f88e626d55804c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
+    },
+    "zstandard_windows": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zstandard_windows",
+        "sha256": "2095eae95f774973088fcbddc094a4ed11d2cac6d731911c987a0c06e743dddd",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.27"
     }
   },
   "sdks": {
