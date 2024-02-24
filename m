From: "Sameer Rahmani" <lxsameer@lxsameer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/llvm/17/mlir/default.nix
Date: Sat, 24 Feb 2024 02:09:12 +0000
Message-ID: <291038.patch.50af26cefd38@nixpkgs.nixlore.dev>
In-Reply-To: <291038@nixpkgs.nixlore.dev>
References: <291038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291038/commits/50af26cefd384382abcb52914a0b8c09d96cc6b3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
(cherry picked from commit 777f8c6a12e3d2c7a3732618accfc29395432be0)
---
 pkgs/development/compilers/llvm/17/mlir/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
index 081b6bf9dd3d..ef4666b1dc99 100644
--- a/pkgs/development/compilers/llvm/17/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/17/mlir/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     #"-DMLIR_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/mlir-tblgen"
   ];
 
-  outputs = [ "out" ];
+  outputs = [ "out" "dev" ];
 
   meta = llvm_meta // {
     homepage = "https://mlir.llvm.org/";
