From: "jooooscha" <57965027+jooooscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/x11/window-managers/qtile.nix
Date: Sat, 08 Feb 2025 14:13:07 +0000
Message-ID: <380376.patch.bb4c60319213@nixpkgs.nixlore.dev>
In-Reply-To: <380376@nixpkgs.nixlore.dev>
References: <380376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380376/commits/bb4c603192138ed6f092c1de463191b2d842ca09
X-GitHub-Login: jooooscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/x11/window-managers/qtile.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 8da5deb4f10b..56cc61bfd6b4 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -14,7 +14,7 @@ in
   options.services.xserver.windowManager.qtile = {
     enable = mkEnableOption "qtile";
 
-    package = mkPackageOption pkgs "qtile" { };
+    package = mkPackageOption pkgs [ "python3Packages" "qtile" ] { };
 
     configFile = mkOption {
       type = with types; nullOr path;
