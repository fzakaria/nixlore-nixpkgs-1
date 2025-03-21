From: "Kovacsics Robert" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg/portals/lxqt: Fix documentation string indent
Date: Fri, 21 Mar 2025 17:47:19 +0000
Message-ID: <391909.patch.357a75fda705@nixpkgs.nixlore.dev>
In-Reply-To: <391909@nixpkgs.nixlore.dev>
References: <391909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391909/commits/357a75fda7058668434fa46f118e71a15f52c608
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spotted this while browsing the code, but double checked and it
looks badly indented in the manpages and on the web too.
---
 nixos/modules/config/xdg/portals/lxqt.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/xdg/portals/lxqt.nix b/nixos/modules/config/xdg/portals/lxqt.nix
index 7549666cb733..77a5f144730d 100644
--- a/nixos/modules/config/xdg/portals/lxqt.nix
+++ b/nixos/modules/config/xdg/portals/lxqt.nix
@@ -27,10 +27,10 @@ in
       default = [ ];
       example = lib.literalExpression ''
         [
-                pkgs.libsForQt5.qtstyleplugin-kvantum
-                pkgs.breeze-qt5
-                pkgs.qtcurve
-              ];
+          pkgs.libsForQt5.qtstyleplugin-kvantum
+          pkgs.breeze-qt5
+          pkgs.qtcurve
+        ];
       '';
       description = ''
         Extra Qt styles that will be available to the
