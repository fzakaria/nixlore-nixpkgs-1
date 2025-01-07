From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symcc: unpin LLVM17
Date: Tue, 07 Jan 2025 12:57:29 +0000
Message-ID: <371790.patch.6ca5e99a09c3@nixpkgs.nixlore.dev>
In-Reply-To: <371790@nixpkgs.nixlore.dev>
References: <371790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371790/commits/6ca5e99a09c30401f7b2fe4bcdafdabac11e85a5
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symcc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/symcc/package.nix b/pkgs/by-name/sy/symcc/package.nix
index fca634adcad8..a6e97cdd8f0b 100644
--- a/pkgs/by-name/sy/symcc/package.nix
+++ b/pkgs/by-name/sy/symcc/package.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  llvm_17,
-  clang_17,
+  llvm,
+  clang,
   z3,
   makeWrapper,
 }:
@@ -48,13 +48,13 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     ninja
-    llvm_17
-    clang_17
+    llvm
+    clang
     makeWrapper
   ];
 
   buildInputs = [
-    llvm_17
+    llvm
     z3
   ];
 
