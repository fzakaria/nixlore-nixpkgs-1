From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_serd:_0.30.16_=E2=86=92_0.32.2?=
Date: Fri, 25 Oct 2024 16:33:22 +0000
Message-ID: <351223.patch.607282c12a5d@nixpkgs.nixlore.dev>
In-Reply-To: <351223@nixpkgs.nixlore.dev>
References: <351223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351223/commits/607282c12a5d8b1db0da9ef35f5bb25f50e05f2b
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/serd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/serd/default.nix b/pkgs/development/libraries/serd/default.nix
index 23accbcfbe6b..fd556b40f1cb 100644
--- a/pkgs/development/libraries/serd/default.nix
+++ b/pkgs/development/libraries/serd/default.nix
@@ -8,18 +8,19 @@
 , pkg-config
 , python3
 , sphinx
+, sphinxygen
 , writeScript
 }:
 
 stdenv.mkDerivation rec {
   pname = "serd";
-  version = "0.30.16";
+  version = "0.32.2";
 
   outputs = [ "out" "dev" "doc" "man" ];
 
   src = fetchurl {
     url = "https://download.drobilla.net/${pname}-${version}.tar.xz";
-    hash = "sha256-9Q9IbaUZzdjQOyDJ5CQU5FkTP1okRBHY5jyu+NmskUY=";
+    hash = "sha256-333CyW8rod7P11bkWOBh3tfYFY0lVVTnaTSDrAljxWs=";
   };
 
   nativeBuildInputs = [
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     sphinx
+    sphinxygen
   ];
 
   postPatch = ''
