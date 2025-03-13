From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] petsc: add pythonSupport to passthru attributes
Date: Thu, 13 Mar 2025 23:11:57 +0000
Message-ID: <389678.patch.9ced50e8f818@nixpkgs.nixlore.dev>
In-Reply-To: <389678@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678/commits/9ced50e8f818309947726371892d0e706e49fa3e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 0d0ae9cf3cc3..c00d34d61006 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -177,7 +177,7 @@ stdenv.mkDerivation rec {
   nativeInstallCheckInputs = [ mpiCheckPhaseHook ];
 
   passthru = {
-    inherit mpiSupport;
+    inherit mpiSupport pythonSupport;
   };
 
   setupHook = ./setup-hook.sh;
