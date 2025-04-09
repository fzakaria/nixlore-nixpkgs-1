From: "Kas Buunk" <kasbuunk@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: upgrade to version 1.24.2
Date: Wed, 09 Apr 2025 14:49:52 +0000
Message-ID: <397395.patch.f6fe111954e6@nixpkgs.nixlore.dev>
In-Reply-To: <397395@nixpkgs.nixlore.dev>
References: <397395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397395/commits/f6fe111954e6f7ed6c3b8b85012f2f99d3866ee9
X-GitHub-Login: kasbuunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
index 1466e415ebc7..f952054a5f6f 100644
--- a/pkgs/development/compilers/go/1.24.nix
+++ b/pkgs/development/compilers/go/1.24.nix
@@ -48,11 +48,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.24.1";
+  version = "1.24.2";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-gkTr9GxlYH2xAiK1gGrrMcH8+JecG2sS9gxnfpo8BlY=";
+    hash = "sha256-ncd/+twW2DehvzLZnGJMtN8GR87nsRnt2eexvMBfLgA=";
   };
 
   strictDeps = true;
