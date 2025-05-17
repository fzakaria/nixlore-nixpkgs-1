From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] osl: use `openimageio`
Date: Sat, 17 May 2025 16:30:14 +0000
Message-ID: <408041.patch.64e60fe76dd2@nixpkgs.nixlore.dev>
In-Reply-To: <408041@nixpkgs.nixlore.dev>
References: <408041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408041/commits/64e60fe76dd2ff8c83d32f72b837e272266f37b5
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/osl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
index ad66b987c5f5..1f73cf5c6fe2 100644
--- a/pkgs/development/compilers/osl/default.nix
+++ b/pkgs/development/compilers/osl/default.nix
@@ -8,7 +8,7 @@
   libxml2,
   zlib,
   openexr,
-  openimageio_2,
+  openimageio,
   llvm,
   boost,
   flex,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
       libclang
       llvm
       openexr
-      openimageio_2
+      openimageio
       partio
       pugixml
       python3.pkgs.pybind11
