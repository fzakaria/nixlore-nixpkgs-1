From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] venera: 1.2.0 -> 1.2.2
Date: Thu, 30 Jan 2025 07:15:39 +0000
Message-ID: <377909.patch.babfd0d6d12c@nixpkgs.nixlore.dev>
In-Reply-To: <377909@nixpkgs.nixlore.dev>
References: <377909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377909/commits/babfd0d6d12cb8854c02e4b8d982f241cf3f94fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venera/package.nix       |   4 +-
 pkgs/by-name/ve/venera/pubspec.lock.json | 102 ++++-------------------
 2 files changed, 18 insertions(+), 88 deletions(-)

diff --git a/pkgs/by-name/ve/venera/package.nix b/pkgs/by-name/ve/venera/package.nix
index ef39fa6c8c32..5c959ff6a9d3 100644
--- a/pkgs/by-name/ve/venera/package.nix
+++ b/pkgs/by-name/ve/venera/package.nix
@@ -14,13 +14,13 @@
 
 flutter327.buildFlutterApplication rec {
   pname = "venera";
-  version = "1.2.0";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "venera-app";
     repo = "venera";
     tag = "v${version}";
-    hash = "sha256-RqrddFzd0+TePVupqVwTjlt/Jpwi++J3JCsltW6KORo=";
+    hash = "sha256-uVy3M5H2zIbHPk5Uug0HBFauiYk5+wR9CJrheATTjbc=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/ve/venera/pubspec.lock.json b/pkgs/by-name/ve/venera/pubspec.lock.json
index 4915cf9bf619..7eb162361f64 100644
--- a/pkgs/by-name/ve/venera/pubspec.lock.json
+++ b/pkgs/by-name/ve/venera/pubspec.lock.json
@@ -40,16 +40,6 @@
       "source": "hosted",
       "version": "1.0.4"
     },
-    "archive": {
-      "dependency": "transitive",
-      "description": {
-        "name": "archive",
-        "sha256": "cb6a278ef2dbb298455e1a713bda08524a175630ec643a242c399c932a0a1f7d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.6.1"
-    },
     "args": {
       "dependency": "transitive",
       "description": {
@@ -70,16 +60,6 @@
       "source": "hosted",
       "version": "2.11.0"
     },
-    "barcode": {
-      "dependency": "transitive",
-      "description": {
-        "name": "barcode",
-        "sha256": "ab180ce22c6555d77d45f0178a523669db67f95856e3378259ef2ffeb43e6003",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.2.8"
-    },
     "battery_plus": {
       "dependency": "direct main",
       "description": {
@@ -100,16 +80,6 @@
       "source": "hosted",
       "version": "2.0.1"
     },
-    "bidi": {
-      "dependency": "transitive",
-      "description": {
-        "name": "bidi",
-        "sha256": "9a712c7ddf708f7c41b1923aa83648a3ed44cfd75b04f72d598c45e5be287f9d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.12"
-    },
     "boolean_selector": {
       "dependency": "transitive",
       "description": {
@@ -371,6 +341,16 @@
       "source": "hosted",
       "version": "1.1.1"
     },
+    "flex_seed_scheme": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flex_seed_scheme",
+        "sha256": "d3ba3c5c92d2d79d45e94b4c6c71d01fac3c15017da1545880c53864da5dfeb0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.5.0"
+    },
     "flutter": {
       "dependency": "direct main",
       "description": "flutter",
@@ -518,8 +498,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "9c99ac258a11f8e91761a5466a190efba3ca64af",
-        "resolved-ref": "9c99ac258a11f8e91761a5466a190efba3ca64af",
+        "ref": "5978d0c7784fbbefcacc573547f0ab01ba59b7b3",
+        "resolved-ref": "5978d0c7784fbbefcacc573547f0ab01ba59b7b3",
         "url": "https://github.com/wgh136/flutter_qjs"
       },
       "source": "git",
@@ -648,16 +628,6 @@
       "source": "hosted",
       "version": "0.1.0"
     },
-    "image": {
-      "dependency": "transitive",
-      "description": {
-        "name": "image",
-        "sha256": "f31d52537dc417fdcde36088fdf11d191026fd5e4fae742491ebd40e5a8bea7d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.3.0"
-    },
     "intl": {
       "dependency": "direct main",
       "description": {
@@ -859,16 +829,6 @@
       "source": "hosted",
       "version": "1.9.0"
     },
-    "path_parsing": {
-      "dependency": "transitive",
-      "description": {
-        "name": "path_parsing",
-        "sha256": "883402936929eac138ee0a45da5b0f2c80f89913e6dc3bf77eb65b84b409c6ca",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.0"
-    },
     "path_provider": {
       "dependency": "direct main",
       "description": {
@@ -929,16 +889,6 @@
       "source": "hosted",
       "version": "2.3.0"
     },
-    "pdf": {
-      "dependency": "direct main",
-      "description": {
-        "name": "pdf",
-        "sha256": "05df53f8791587402493ac97b9869d3824eccbc77d97855f4545cf72df3cae07",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.11.1"
-    },
     "petitparser": {
       "dependency": "transitive",
       "description": {
@@ -990,16 +940,6 @@
       "source": "hosted",
       "version": "3.9.1"
     },
-    "qr": {
-      "dependency": "transitive",
-      "description": {
-        "name": "qr",
-        "sha256": "5a1d2586170e172b8a8c8470bbbffd5eb0cd38a66c0d77155ea138d3af3a4445",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.2"
-    },
     "rhttp": {
       "dependency": "direct main",
       "description": {
@@ -1217,16 +1157,6 @@
       "source": "hosted",
       "version": "0.7.3"
     },
-    "text_scroll": {
-      "dependency": "direct main",
-      "description": {
-        "name": "text_scroll",
-        "sha256": "7869d86a6fdd725dee56bdd150216a99f0372b82fbfcac319214dbd5f36e1908",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.0"
-    },
     "typed_data": {
       "dependency": "transitive",
       "description": {
@@ -1419,7 +1349,7 @@
       "version": "6.5.0"
     },
     "yaml": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "yaml",
         "sha256": "75769501ea3489fca56601ff33454fe45507ea3bfb014161abc3b43ae25989d5",
@@ -1432,15 +1362,15 @@
       "dependency": "direct main",
       "description": {
         "name": "zip_flutter",
-        "sha256": "be21152c35fcb6d0ef4ce89fc3aed681f7adc0db5490ca3eb5893f23fd20e646",
+        "sha256": "fe63ef9098bb2426b001adba2e28029820d71ce80cce957a36676bd6b3227245",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.6"
+      "version": "0.0.9"
     }
   },
   "sdks": {
     "dart": ">=3.6.0 <4.0.0",
-    "flutter": ">=3.27.1"
+    "flutter": ">=3.27.3"
   }
 }
