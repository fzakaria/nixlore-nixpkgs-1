From: "Stephane Jeandeaux" <sjeandeaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go1.23.5 to go1.23.6
Date: Wed, 12 Feb 2025 09:15:37 +0000
Message-ID: <381410.patch.98c6afc3e820@nixpkgs.nixlore.dev>
In-Reply-To: <381410@nixpkgs.nixlore.dev>
References: <381410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381410/commits/98c6afc3e8205735d61cb926139189620dfcf13a
X-GitHub-Login: sjeandeaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash = openssl dgst -sha256 -binary go1.23.6.src.tar.gz | openssl base64 -a
---
 pkgs/development/compilers/go/1.23.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
index 76a3e8548681..514cf806be38 100644
--- a/pkgs/development/compilers/go/1.23.nix
+++ b/pkgs/development/compilers/go/1.23.nix
@@ -49,11 +49,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.23.5";
+  version = "1.23.6";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-pvP0u9PmvdYm95tmjyEvu1ZJ2vdQhPt5tnigrk2XQjs=";
+    hash = "sha256-A5xbBOZSedrO7opvcecL0Fz1uAF4K293xuGeLtBREiI=";
   };
 
   strictDeps = true;
