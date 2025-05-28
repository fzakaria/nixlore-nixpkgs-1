From: "Maxwell Rupp" <gignsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] nixos/nufetch: suggested changes to config-maker.nix #2
Date: Wed, 28 May 2025 15:48:53 +0000
Message-ID: <411780.patch.f2b960cfe3d8@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/f2b960cfe3d83ad1c097c536b60d1a4117b819d5
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 nixos/modules/programs/nufetch/lib/config-maker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nufetch/lib/config-maker.nix b/nixos/modules/programs/nufetch/lib/config-maker.nix
index 64e097fecd6b..fe3c64228b6e 100644
--- a/nixos/modules/programs/nufetch/lib/config-maker.nix
+++ b/nixos/modules/programs/nufetch/lib/config-maker.nix
@@ -34,7 +34,7 @@ let
     print_info() {
       info title
       info underline
-      ${lib.concatStringsSep "\n  " configLines}
+      ${lib.concatStrings configLines}
       ${cfg.extraPrintInfoFields}
       info cols
     }
