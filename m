From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/miriway: enable xdg.icons
Date: Wed, 17 Jul 2024 13:20:28 +0000
Message-ID: <327913.patch.e4582da98530@nixpkgs.nixlore.dev>
In-Reply-To: <327913@nixpkgs.nixlore.dev>
References: <327913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327913/commits/e4582da985304508de7c1bc7f184c6d875deedb6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/miriway.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/miriway.nix b/nixos/modules/programs/miriway.nix
index 418bb3dc4f2d..b3d103f8a89d 100644
--- a/nixos/modules/programs/miriway.nix
+++ b/nixos/modules/programs/miriway.nix
@@ -72,6 +72,8 @@ in {
 
     # To make the Miriway session available if a display manager like SDDM is enabled:
     services.displayManager.sessionPackages = [ pkgs.miriway ];
+
+    xdg.icons.enable = true;
   };
 
   meta.maintainers = with lib.maintainers; [ OPNA2608 ];
