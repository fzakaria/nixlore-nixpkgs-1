From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloomeetunes: 2.11.4 -> 2.11.6
Date: Mon, 12 May 2025 03:25:45 +0000
Message-ID: <406337.patch.bcc707c4ec7c@nixpkgs.nixlore.dev>
In-Reply-To: <406337@nixpkgs.nixlore.dev>
References: <406337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406337/commits/bcc707c4ec7c6b0f7db5019dd3c8c3e830b5ba38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloomeetunes/package.nix      |  6 ++--
 .../by-name/bl/bloomeetunes/pubspec.lock.json | 30 -------------------
 2 files changed, 3 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/bl/bloomeetunes/package.nix b/pkgs/by-name/bl/bloomeetunes/package.nix
index 91985748a386..c155618d562d 100644
--- a/pkgs/by-name/bl/bloomeetunes/package.nix
+++ b/pkgs/by-name/bl/bloomeetunes/package.nix
@@ -10,13 +10,13 @@
 
 flutter324.buildFlutterApplication rec {
   pname = "bloomeetunes";
-  version = "2.11.4";
+  version = "2.11.6";
 
   src = fetchFromGitHub {
     owner = "HemantKArya";
     repo = "BloomeeTunes";
-    tag = "v${version}+169";
-    hash = "sha256-7YpOo1n8vsO3CTRoRioJzf3GJx4Hg4NB+oNDCTmsVyM=";
+    tag = "v${version}+171";
+    hash = "sha256-gSAe5S5rdcNLP4v7NTchQj3UJ/h6msLax9H77w+JJnk=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
index 590c6ddce023..7ac5e40f623a 100644
--- a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
+++ b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
@@ -490,26 +490,6 @@
       "source": "hosted",
       "version": "2.0.7"
     },
-    "extended_image": {
-      "dependency": "direct main",
-      "description": {
-        "name": "extended_image",
-        "sha256": "9786aab821aac117763d6e4419cd49f5031fbaacfe3fd212c5b313d0334c37a9",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "8.2.1"
-    },
-    "extended_image_library": {
-      "dependency": "transitive",
-      "description": {
-        "name": "extended_image_library",
-        "sha256": "9a94ec9314aa206cfa35f16145c3cd6e2c924badcc670eaaca8a3a8063a68cd7",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.0.5"
-    },
     "fading_edge_scrollview": {
       "dependency": "transitive",
       "description": {
@@ -778,16 +758,6 @@
       "source": "hosted",
       "version": "1.2.2"
     },
-    "http_client_helper": {
-      "dependency": "transitive",
-      "description": {
-        "name": "http_client_helper",
-        "sha256": "8a9127650734da86b5c73760de2b404494c968a3fd55602045ffec789dac3cb1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.0"
-    },
     "http_multi_server": {
       "dependency": "transitive",
       "description": {
