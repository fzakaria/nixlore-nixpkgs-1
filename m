From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] s
Date: Sat, 11 Jan 2025 17:30:30 +0000
Message-ID: <372991.patch.6dbcc7b352ee@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/6dbcc7b352ee47c5fc9c34dcb06465b71b433f81
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 2df1dca17f55..628845e18eff 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
   unpackPhase = false;
   dontConfigure = true;
   dontBuild = true;
-  buildInputs = [ autoPatchelfHook ];
+  buildInputs = [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib remarkable2-toolchain glib gtk3 xorg.libX11 xorg.libXrandr ];
 
 #  patchPhase = let
 #    pkgs = import <nixpkgs> {};
@@ -107,8 +107,8 @@ stdenv.mkDerivation rec {
 
 desktopItem = makeDesktopItem rec {
   name = "War Thunder";
-  exec = "$HOME/.aces64/acesx86_64";
-  icon = "${pkgs.WarThunder}/launcher.ico";
+  exec = "War-Thunder/086d99e/acesx86_64";
+  icon = "launcher.ico";
   desktopName = "War Thunder";
   terminal = true;
   categories = [ "Game" ];
