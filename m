From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_24: 1.24.1 -> 1.24.2
Date: Tue, 01 Apr 2025 16:58:45 +0000
Message-ID: <395229.patch.b71ba3e965e6@nixpkgs.nixlore.dev>
In-Reply-To: <395229@nixpkgs.nixlore.dev>
References: <395229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395229/commits/b71ba3e965e6bde5fad958c5429313f905c9b627
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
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
