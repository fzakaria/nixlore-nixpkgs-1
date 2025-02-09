From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/32] brogue: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:13 +0000
Message-ID: <380760.patch.31ef5c4f60b5@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/31ef5c4f60b597ddc5ab0acb2602759da3e8f26b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brogue/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/br/brogue/package.nix b/pkgs/by-name/br/brogue/package.nix
index 7f133c1dae99..c450b7c0ab5f 100644
--- a/pkgs/by-name/br/brogue/package.nix
+++ b/pkgs/by-name/br/brogue/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sites.google.com/site/broguegame/";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [
-      AndersonTorres
       fgaz
     ];
     platforms = [ "x86_64-linux" ];
