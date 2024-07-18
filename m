From: =?utf-8?q?Emin_Ar=C4=B1can?= <emin.arican@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colloid-icon-theme: new scheme variants
Date: Thu, 18 Jul 2024 23:25:49 +0000
Message-ID: <328286.patch.b899747113ae@nixpkgs.nixlore.dev>
In-Reply-To: <328286@nixpkgs.nixlore.dev>
References: <328286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328286/commits/b899747113ae8463e4235d47338a456ca8c24e06
X-GitHub-Login: eminarican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/colloid-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/colloid-icon-theme/default.nix b/pkgs/data/icons/colloid-icon-theme/default.nix
index 1e14e7112955..17debd4132a4 100644
--- a/pkgs/data/icons/colloid-icon-theme/default.nix
+++ b/pkgs/data/icons/colloid-icon-theme/default.nix
@@ -13,7 +13,7 @@ let
   pname = "colloid-icon-theme";
 
 in
-lib.checkListOfEnum "${pname}: scheme variants" [ "default" "nord" "dracula" "all" ] schemeVariants
+lib.checkListOfEnum "${pname}: scheme variants" [ "default" "nord" "dracula" "gruvbox" "everforest" "catppuccin" "all" ] schemeVariants
 lib.checkListOfEnum "${pname}: color variants" [ "default" "purple" "pink" "red" "orange" "yellow" "green" "teal" "grey" "all" ] colorVariants
 
 stdenvNoCC.mkDerivation rec {
