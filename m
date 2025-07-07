From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libtorrent-rasterbar-2_0_x: drop unused dependencies
Date: Mon, 07 Jul 2025 13:08:06 +0000
Message-ID: <423198.patch.a6c744adf0f6@nixpkgs.nixlore.dev>
In-Reply-To: <423198@nixpkgs.nixlore.dev>
References: <423198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423198/commits/a6c744adf0f6fbd6629defdf92d332b3e035061e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
index 9b959a454fe4..d4371b7720e8 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
@@ -40,8 +40,6 @@ stdenv.mkDerivation {
   buildInputs = [
     boostPython
     openssl
-    zlib
-    ncurses
   ];
 
   strictDeps = true;
