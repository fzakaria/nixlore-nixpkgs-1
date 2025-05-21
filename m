From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jimtcl: unmark as broken on Darwin
Date: Wed, 21 May 2025 12:24:03 +0000
Message-ID: <409397.patch.cfcba5424dd5@nixpkgs.nixlore.dev>
In-Reply-To: <409397@nixpkgs.nixlore.dev>
References: <409397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409397/commits/cfcba5424dd55eb4a21c9502b575dcc708c1e1df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3002620b903a67bf9ccb26e698215a6af86a663)
---
 pkgs/by-name/ji/jimtcl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ji/jimtcl/package.nix b/pkgs/by-name/ji/jimtcl/package.nix
index 908a550d29c1..13181a2c0e5c 100644
--- a/pkgs/by-name/ji/jimtcl/package.nix
+++ b/pkgs/by-name/ji/jimtcl/package.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://jim.tcl.tk/";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       dbohdan
       fgaz
