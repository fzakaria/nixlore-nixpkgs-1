From: "Nikita" <50599445+nasrally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] Update nixos/modules/programs/xppen.nix
Date: Thu, 01 Feb 2024 22:52:05 +0000
Message-ID: <285660.patch.2610a703e618@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/2610a703e6186d3b827e6b18eafd6edbc4ea9e3a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nuko <host@nuko.city>
---
 nixos/modules/programs/xppen.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index 7f82e48db7d0..ba41242d0a01 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -13,9 +13,7 @@ in
   config = mkIf cfg.enable {
     hardware.uinput.enable = true;
 
-    environment.systemPackages = [
-      cfg.package
-    ];
+    environment.systemPackages = [ cfg.package ];
 
     services.udev.packages = [ cfg.package ];
 
