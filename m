From: "Jonas-Taha El Sesiy" <github@elsesiy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.22.5 -> 1.22.6
Date: Wed, 07 Aug 2024 19:28:09 +0000
Message-ID: <333066.patch.e2da89f4e563@nixpkgs.nixlore.dev>
In-Reply-To: <333066@nixpkgs.nixlore.dev>
References: <333066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333066/commits/e2da89f4e563e149508f28c64ef02cf18e45440f
X-GitHub-Login: elsesiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jonas-Taha El Sesiy <github@elsesiy.com>
---
 pkgs/development/compilers/go/1.22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
index 447b9815fbe0..5cc070d34e0d 100644
--- a/pkgs/development/compilers/go/1.22.nix
+++ b/pkgs/development/compilers/go/1.22.nix
@@ -47,11 +47,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.22.5";
+  version = "1.22.6";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-rJxyPyJJaa7mJLw0/TTJ4T8qIS11xxyAfeZEu0bhEvY=";
+    hash = "sha256-nkjZnVGYgleZF9gYnBfpjDc84lq667mHcuKScIiZKlE=";
   };
 
   strictDeps = true;
