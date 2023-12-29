From: "Nano Twerpus" <nanotwerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "Update default.nix"
Date: Fri, 29 Dec 2023 03:38:24 +0000
Message-ID: <277458.patch.8bc9b44be9ce@nixpkgs.nixlore.dev>
In-Reply-To: <277458@nixpkgs.nixlore.dev>
References: <277458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277458/commits/8bc9b44be9ce19e761edadd5c5131e057e201e20
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 550c7a74dc245f10c6234517d5c836f818ffbbff.
---
 pkgs/data/themes/catppuccin-gtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
index 79e1bca4c4f5..f0f8ba013e2f 100644
--- a/pkgs/data/themes/catppuccin-gtk/default.nix
+++ b/pkgs/data/themes/catppuccin-gtk/default.nix
@@ -16,7 +16,7 @@
 let
   validAccents = [ "blue" "flamingo" "green" "lavender" "maroon" "mauve" "peach" "pink" "red" "rosewater" "sapphire" "sky" "teal" "yellow" ];
   validSizes = [ "standard" "compact" ];
-  validTweaks = [ "black" "rimless" "normal" ];
+  validTweaks = [ "black" "rimless" "normal" "float" ];
   validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
 
   pname = "catppuccin-gtk";
@@ -82,6 +82,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/catppuccin/gtk";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ fufexan dixslyf ];
+    maintainers = with maintainers; [ fufexan PlayerNameHere ];
   };
 }
