From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melos: 6.2.0 -> 6.3.2
Date: Fri, 23 May 2025 07:07:11 +0000
Message-ID: <410061.patch.6e809040cc7a@nixpkgs.nixlore.dev>
In-Reply-To: <410061@nixpkgs.nixlore.dev>
References: <410061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410061/commits/6e809040cc7a7e17357eb98ca7a98a57807b9f7d
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melos/package.nix       |  4 +--
 pkgs/by-name/me/melos/pubspec.lock.json | 40 +++++++++----------------
 2 files changed, 16 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
index 4d9654af977c..a821d74fdb66 100644
--- a/pkgs/by-name/me/melos/package.nix
+++ b/pkgs/by-name/me/melos/package.nix
@@ -5,12 +5,12 @@
 }:
 let
   pname = "melos";
-  version = "6.2.0";
+  version = "6.3.2";
   src = fetchFromGitHub {
     owner = "invertase";
     repo = "melos";
     rev = "melos-v${version}";
-    hash = "sha256-00K/LwrwjvO4LnXM2PDooQMJ6sXcJy9FBErtEwoMZlM=";
+    hash = "sha256-hD4UlQPFugRqtOZecyT/6wV3vFocoQ6OO5w+SZsYdO0=";
   };
 in
 buildDartApplication {
diff --git a/pkgs/by-name/me/melos/pubspec.lock.json b/pkgs/by-name/me/melos/pubspec.lock.json
index 959553a3e607..3b04d9d91464 100644
--- a/pkgs/by-name/me/melos/pubspec.lock.json
+++ b/pkgs/by-name/me/melos/pubspec.lock.json
@@ -100,6 +100,16 @@
       "source": "hosted",
       "version": "1.3.1"
     },
+    "checked_yaml": {
+      "dependency": "transitive",
+      "description": {
+        "name": "checked_yaml",
+        "sha256": "feb6bed21949061731a7a75fc5d2aa727cf160b91af9a3e464c5e3a32e28b5ff",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.3"
+    },
     "cli_launcher": {
       "dependency": "direct main",
       "description": {
@@ -470,25 +480,15 @@
       "source": "hosted",
       "version": "0.4.0"
     },
-    "pubspec": {
+    "pubspec_parse": {
       "dependency": "direct main",
       "description": {
-        "name": "pubspec",
-        "sha256": "f534a50a2b4d48dc3bc0ec147c8bd7c304280fff23b153f3f11803c4d49d927e",
+        "name": "pubspec_parse",
+        "sha256": "81876843eb50dc2e1e5b151792c9a985c5ed2536914115ed04e9c8528f6647b0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.0"
-    },
-    "quiver": {
-      "dependency": "transitive",
-      "description": {
-        "name": "quiver",
-        "sha256": "b1c1ac5ce6688d77f65f3375a9abb9319b3cb32486bdc7a1e0fdf004d7ba4e47",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.2.1"
+      "version": "1.4.0"
     },
     "shelf": {
       "dependency": "transitive",
@@ -650,16 +650,6 @@
       "source": "hosted",
       "version": "1.3.2"
     },
-    "uri": {
-      "dependency": "transitive",
-      "description": {
-        "name": "uri",
-        "sha256": "889eea21e953187c6099802b7b4cf5219ba8f3518f604a1033064d45b1b8268a",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.0"
-    },
     "vm_service": {
       "dependency": "transitive",
       "description": {
@@ -745,5 +735,3 @@
     "dart": ">=3.3.0 <4.0.0"
   }
 }
-
-
