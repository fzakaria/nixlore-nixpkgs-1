From: "w" <105697122+wjjunyor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update Removed trailspaces in invoiceplane.nix
Date: Sun, 02 Jun 2024 16:14:22 +0000
Message-ID: <316699.patch.2ec0eace5818@nixpkgs.nixlore.dev>
In-Reply-To: <316699@nixpkgs.nixlore.dev>
References: <316699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316699/commits/2ec0eace5818febd4e53daa95d02d568cf851ee0
X-GitHub-Login: wjjunyor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invoiceplane.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index 83332fdac104..307d8a7042ad 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -225,7 +225,7 @@ in
 
         options.sites = mkOption {
           type = types.attrsOf (types.submodule siteOpts);
-          default = {};  
+          default = {};
           description = "Specification of one or more InvoicePlane sites to serve";
         };
 
