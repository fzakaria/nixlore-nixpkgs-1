From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.timed,qt6Packages.timed: 3.6.23 -> 3.6.24
Date: Sun, 08 Jun 2025 10:02:56 +0000
Message-ID: <414968.patch.cae972af0a7a@nixpkgs.nixlore.dev>
In-Reply-To: <414968@nixpkgs.nixlore.dev>
References: <414968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414968/commits/cae972af0a7a293b6b17aa4afefda3d0db1a20da
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/timed/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/system/timed/default.nix b/pkgs/applications/system/timed/default.nix
index 8fa9e5f93464..0824c04552d1 100644
--- a/pkgs/applications/system/timed/default.nix
+++ b/pkgs/applications/system/timed/default.nix
@@ -5,7 +5,6 @@
   gitUpdater,
   testers,
   libiodata,
-  pcre-cpp,
   pkg-config,
   qmake,
   qtbase,
@@ -16,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timed";
-  version = "3.6.23";
+  version = "3.6.24";
 
   outputs = [
     "out"
@@ -28,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sailfishos";
     repo = "timed";
     tag = finalAttrs.version;
-    hash = "sha256-EJ0xxAkrISQfylBneYAEOINRvMUTWWw4E5GKjbq67aU=";
+    hash = "sha256-6axLd3XRCIsuYnKQ0AiCD6Cxut9Ck9hNWwIbkj4Aza8=";
   };
 
   postPatch = ''
@@ -72,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libiodata
-    pcre-cpp
     sailfish-access-control
   ];
 
