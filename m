From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ldc: bump to LLVM 19
Date: Sun, 15 Dec 2024 23:51:40 +0000
Message-ID: <365462.patch.b8f6897e05cc@nixpkgs.nixlore.dev>
In-Reply-To: <365462@nixpkgs.nixlore.dev>
References: <365462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365462/commits/b8f6897e05cc09649fa99ab103e358dd6e25bf14
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ld/ldc/package.nix b/pkgs/by-name/ld/ldc/package.nix
index f19888edc9af..292c0e813146 100644
--- a/pkgs/by-name/ld/ldc/package.nix
+++ b/pkgs/by-name/ld/ldc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  llvm_18,
+  llvm_19,
   curl,
   tzdata,
   lit,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       ldcBootstrap
       lit
       lit.python
-      llvm_18.dev
+      llvm_19.dev
       makeWrapper
       ninja
       unzip
