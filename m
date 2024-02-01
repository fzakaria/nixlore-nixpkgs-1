From: "Nikita" <50599445+nasrally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] Remove mdDoc
Date: Thu, 01 Feb 2024 22:52:04 +0000
Message-ID: <285660.patch.dfccabacfb51@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/dfccabacfb51c313011fcf6bd6a5d97210793485
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nuko <host@nuko.city>
---
 nixos/modules/programs/xppen.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index 78a27aa730fa..7f82e48db7d0 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -6,7 +6,7 @@ in
 
 {
   options.programs.xppen = {
-    enable = mkEnableOption (lib.mdDoc "XPPen PenTablet application");
+    enable = mkEnableOption "XPPen PenTablet application";
     package = mkPackageOption pkgs "xppen" { };
   };
 
