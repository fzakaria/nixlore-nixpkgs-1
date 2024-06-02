From: "w" <105697122+wjjunyor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update invoiceplane.nix
Date: Sun, 02 Jun 2024 16:14:19 +0000
Message-ID: <316699.patch.2752dd87ca7e@nixpkgs.nixlore.dev>
In-Reply-To: <316699@nixpkgs.nixlore.dev>
References: <316699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316699/commits/2752dd87ca7ebb55ca0fa838120c6384af6db59f
X-GitHub-Login: wjjunyor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corrected .sites description
---
 nixos/modules/services/web-apps/invoiceplane.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index c3dbb88619b3..83332fdac104 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -225,8 +225,8 @@ in
 
         options.sites = mkOption {
           type = types.attrsOf (types.submodule siteOpts);
-          default = {};
-          description = "Specification of one or more WordPress sites to serve";
+          default = {};  
+          description = "Specification of one or more InvoicePlane sites to serve";
         };
 
         options.webserver = mkOption {
