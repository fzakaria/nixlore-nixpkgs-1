From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] osl: build with openexr 3
Date: Wed, 10 Jan 2024 01:48:10 +0000
Message-ID: <279945.patch.bde7ea261099@nixpkgs.nixlore.dev>
In-Reply-To: <279945@nixpkgs.nixlore.dev>
References: <279945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279945/commits/bde7ea261099a5fdb505dd91e403be8a9049ec80
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/osl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
index 281568487837..9b078b74b4bd 100644
--- a/pkgs/development/compilers/osl/default.nix
+++ b/pkgs/development/compilers/osl/default.nix
@@ -6,7 +6,7 @@
 , libclang
 , libxml2
 , zlib
-, openexr
+, openexr_3
 , openimageio
 , llvm
 , boost
@@ -61,7 +61,7 @@ in stdenv.mkDerivation rec {
     boost_static
     libclang
     llvm
-    openexr
+    openexr_3
     openimageio
     partio
     pugixml
