From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/odoo: say what it is in the "enable" option
Date: Sun, 31 Mar 2024 18:36:09 +0000
Message-ID: <300529.patch.864647b40b50@nixpkgs.nixlore.dev>
In-Reply-To: <300529@nixpkgs.nixlore.dev>
References: <300529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300529/commits/864647b40b50818ff4bb63b02e3c1cb28ca7bb13
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/finance/odoo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index aa9bd0014d98..dcbded3515c0 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -9,7 +9,7 @@ in
 {
   options = {
     services.odoo = {
-      enable = mkEnableOption (lib.mdDoc "odoo");
+      enable = mkEnableOption (lib.mdDoc "odoo, a suite of web based open source business apps");
 
       package = mkPackageOption pkgs "odoo" { };
 
