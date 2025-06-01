From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] protoc-gen-dart: 22.1.0 -> 22.3.0
Date: Sun, 01 Jun 2025 18:38:18 +0000
Message-ID: <412996.patch.5e0d8687e123@nixpkgs.nixlore.dev>
In-Reply-To: <412996@nixpkgs.nixlore.dev>
References: <412996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412996/commits/5e0d8687e1237b13268c0a017e4a13d298330bcb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-dart/package.nix       | 4 ++--
 pkgs/by-name/pr/protoc-gen-dart/pubspec.lock.json | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-dart/package.nix b/pkgs/by-name/pr/protoc-gen-dart/package.nix
index b0bc5075a723..6b2610cd709e 100644
--- a/pkgs/by-name/pr/protoc-gen-dart/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-dart/package.nix
@@ -6,13 +6,13 @@
 
 buildDartApplication rec {
   pname = "protoc-gen-dart";
-  version = "22.1.0";
+  version = "22.3.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "protobuf.dart";
     tag = "protoc_plugin-v${version}";
-    hash = "sha256-GQw40xyZ5a42Vq9g4u+6pUEmkB6zPGpBVofyo5Qgdc0=";
+    hash = "sha256-P2h1M7Wga0qOrI/sTUrQ6k/a5gqKVqAfs/J1eGFHHwg=";
   };
 
   sourceRoot = "${src.name}/protoc_plugin";
diff --git a/pkgs/by-name/pr/protoc-gen-dart/pubspec.lock.json b/pkgs/by-name/pr/protoc-gen-dart/pubspec.lock.json
index edc868fb233e..13b7eb5483a6 100644
--- a/pkgs/by-name/pr/protoc-gen-dart/pubspec.lock.json
+++ b/pkgs/by-name/pr/protoc-gen-dart/pubspec.lock.json
@@ -303,11 +303,12 @@
     "protobuf": {
       "dependency": "direct main",
       "description": {
-        "path": "../protobuf",
-        "relative": true
+        "name": "protobuf",
+        "sha256": "579fe5557eae58e3adca2e999e38f02441d8aa908703854a9e0a0f47fa857731",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "4.0.1-wip"
+      "source": "hosted",
+      "version": "4.1.0"
     },
     "pub_semver": {
       "dependency": "transitive",
