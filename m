From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] Update pkgs/by-name/do/doas-keepenv/package.nix
Date: Tue, 06 May 2025 17:25:37 +0000
Message-ID: <404690.patch.342cad596f4c@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/342cad596f4cdaa3eb5c0837b7c3b6328dda259f
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/do/doas-keepenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index f673965b9498..63c38181b6e8 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -8,7 +8,7 @@
   fetchurl
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "doas-keepenv";
   version = "1.0-1";
 
