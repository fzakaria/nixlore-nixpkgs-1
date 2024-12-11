From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/portunus: fix defaultText
Date: Wed, 11 Dec 2024 23:07:07 +0000
Message-ID: <364382.patch.e45d19ea8bd2@nixpkgs.nixlore.dev>
In-Reply-To: <364382@nixpkgs.nixlore.dev>
References: <364382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364382/commits/e45d19ea8bd2aec774693f90de246fc97a260212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/portunus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index 6f2ca0a83c8d..0ab9d69df96a 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -120,7 +120,7 @@ in
       package = lib.mkOption {
         type = lib.types.package;
         default = pkgs.openldap;
-        defaultText = lib.literalExpression "pkgs.openldap.override { libxcrypt = pkgs.libxcrypt-legacy; }";
+        defaultText = lib.literalExpression "pkgs.openldap";
         description = "The OpenLDAP package to use.";
       };
 
