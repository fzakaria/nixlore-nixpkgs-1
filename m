From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/portal: drop default default
Date: Tue, 16 Jul 2024 17:30:16 +0000
Message-ID: <327703.patch.3a27ea69c7b5@nixpkgs.nixlore.dev>
In-Reply-To: <327703@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703/commits/3a27ea69c7b5a047c3e6bc60590908458dd6f5ca
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/portal.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
index 617a342c1a70..731b33b22d94 100644
--- a/nixos/modules/config/xdg/portal.nix
+++ b/nixos/modules/config/xdg/portal.nix
@@ -36,11 +36,7 @@ in
   };
 
   options.xdg.portal = {
-    enable =
-      mkEnableOption ''[xdg desktop integration](https://github.com/flatpak/xdg-desktop-portal)''
-      // {
-        default = false;
-      };
+    enable = mkEnableOption ''[xdg desktop integration](https://github.com/flatpak/xdg-desktop-portal)'';
 
     extraPortals = mkOption {
       type = types.listOf types.package;
