From: "Sameer Rahmani" <lxsameer@lxsameer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/llvm/17/mlir/default.nix
Date: Fri, 12 Jan 2024 20:20:21 +0000
Message-ID: <280572.patch.777f8c6a12e3@nixpkgs.nixlore.dev>
In-Reply-To: <280572@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572/commits/777f8c6a12e3d2c7a3732618accfc29395432be0
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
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
