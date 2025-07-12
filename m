From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] dmenu: remove unused zlib
Date: Sat, 12 Jul 2025 16:26:53 +0000
Message-ID: <424634.patch.1a1cc628def3@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/1a1cc628def37d9ca1ed9d8a4dacafb667749a10
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 41c301226052..55121250203a 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -6,7 +6,6 @@
   libX11,
   libXinerama,
   libXft,
-  zlib,
   writeText,
   # customization
   config,
@@ -30,7 +29,6 @@ stdenv.mkDerivation rec {
     fontconfig
     libX11
     libXinerama
-    zlib
     libXft
   ] ++ extraLibs;
 
