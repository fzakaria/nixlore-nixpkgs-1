From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] typos are bullshit
Date: Sat, 11 Jan 2025 17:31:19 +0000
Message-ID: <372991.patch.75216557582b@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/75216557582b597738102de17343ad5ce49a10ea
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 6c9255218f7e..e32b46cadef5 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, patchelf, makeWrapper, writeShellApplication, makeDesktopItem, gtk3, glib, xorg, remarkable2-toolchain, bash, autoPatchelfHook, copyDesktopItem }:
+{ stdenv, lib, fetchurl, patchelf, makeWrapper, writeShellApplication, makeDesktopItem, gtk3, glib, xorg, remarkable2-toolchain, bash, autoPatchelfHook, copyDesktopItems }:
 
 let
   acesx86_64 = writeShellApplication {
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
   unpackPhase = false;
   dontConfigure = true;
   dontBuild = true;
-  nativeBuildInputs = [ copyDesktopItem ];
+  nativeBuildInputs = [ copyDesktopItems ];
   buildInputs = [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib remarkable2-toolchain glib gtk3 xorg.libX11 xorg.libXrandr ];
 
 #  patchPhase = let
