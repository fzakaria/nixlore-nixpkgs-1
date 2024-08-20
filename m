From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: 1.15.0 -> 1.15.4
Date: Tue, 20 Aug 2024 22:59:41 +0000
Message-ID: <336188.patch.27d5b878eabc@nixpkgs.nixlore.dev>
In-Reply-To: <336188@nixpkgs.nixlore.dev>
References: <336188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336188/commits/27d5b878eabcf7e9fd88ab7e58e96916da59bf42
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/package.nix       |  6 ++--
 pkgs/by-name/lo/localsend/pubspec.lock.json | 32 ++++-----------------
 2 files changed, 9 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 8fbfc3acbf0d..504500cad7aa 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -14,7 +14,7 @@
 
 let
   pname = "localsend";
-  version = "1.15.0";
+  version = "1.15.4";
 
   linux = flutter313.buildFlutterApplication rec {
     inherit pname version;
@@ -23,7 +23,7 @@ let
       owner = pname;
       repo = pname;
       rev = "v${version}";
-      hash = "sha256-u/vPVuY2YX+LQGzqiohtaYcUu7lEmGkcsWDMBIaXKok=";
+      hash = "sha256-kfqLYe15NIRH12+AastWkLBk4L0MKEV5XZ/klE+pK7g=";
     };
 
     sourceRoot = "${src.name}/app";
@@ -75,7 +75,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/localsend/localsend/releases/download/v${version}/LocalSend-${version}.dmg";
-      hash = "sha256-45IV2rDaL5tAOLLqPrMHHHFJaiFqmDyTyro6RilI0Zo=";
+      hash = "sha256-ZU2aXZNKo01TnXNH0e+r0l4J5HIILmGam3T4+6GaeA4=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/lo/localsend/pubspec.lock.json b/pkgs/by-name/lo/localsend/pubspec.lock.json
index 6969397b6009..55af791cddd5 100644
--- a/pkgs/by-name/lo/localsend/pubspec.lock.json
+++ b/pkgs/by-name/lo/localsend/pubspec.lock.json
@@ -473,11 +473,11 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "d1d0ac3966b36dc3e66eeefb40280c17feb87fa2099c6e22e6a1fc959327bd03",
+        "sha256": "45c70b43df893027e441a6fa0aacc8f484fb9f9c60c746dc8f1dc4f774cf55cd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.0.0+1"
+      "version": "8.0.2"
     },
     "file_selector": {
       "dependency": "direct main",
@@ -743,16 +743,6 @@
       "source": "hosted",
       "version": "3.0.0"
     },
-    "http_methods": {
-      "dependency": "transitive",
-      "description": {
-        "name": "http_methods",
-        "sha256": "6bccce8f1ec7b5d701e7921dca35e202d425b57e317ba1a37f2638590e29e566",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.1"
-    },
     "http_multi_server": {
       "dependency": "transitive",
       "description": {
@@ -1595,7 +1585,7 @@
       "version": "0.8.1"
     },
     "shelf": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "shelf",
         "sha256": "ad29c505aee705f41a4d8963641f91ac4cee3c8fad5947e033390a7bd8180fa4",
@@ -1614,16 +1604,6 @@
       "source": "hosted",
       "version": "3.0.2"
     },
-    "shelf_router": {
-      "dependency": "direct main",
-      "description": {
-        "name": "shelf_router",
-        "sha256": "f5e5d492440a7fb165fe1e2e1a623f31f734d3370900070b2b1e0d0428d59864",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.4"
-    },
     "shelf_static": {
       "dependency": "transitive",
       "description": {
@@ -2101,14 +2081,14 @@
       "version": "1.1.0"
     },
     "web": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "web",
-        "sha256": "dc8ccd225a2005c1be616fe02951e2e342092edf968cf0844220383757ef8f10",
+        "sha256": "97da13628db363c635202ad97068d47c5b8aa555808e7a9411963c533b449b27",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.4-beta"
+      "version": "0.5.1"
     },
     "web_socket_channel": {
       "dependency": "transitive",
