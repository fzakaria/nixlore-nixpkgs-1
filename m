From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/qbe/default.nix
Date: Fri, 16 Feb 2024 12:52:10 +0000
Message-ID: <289276.patch.0ea6716339cb@nixpkgs.nixlore.dev>
In-Reply-To: <289276@nixpkgs.nixlore.dev>
References: <289276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289276/commits/0ea6716339cb01386634122b3e05d323e79be961
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/qbe/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
index f79e09dc5c67..d9694c9b4bce 100644
--- a/pkgs/development/compilers/qbe/default.nix
+++ b/pkgs/development/compilers/qbe/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchzip
 , callPackage
-,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qbe";
