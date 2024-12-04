From: "w" <105697122+wjjunyor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/invoiceplane: fix sites option description (#316699)
Date: Wed, 04 Dec 2024 14:48:16 +0000
Message-ID: <361779.patch.def5b738ed7b@nixpkgs.nixlore.dev>
In-Reply-To: <361779@nixpkgs.nixlore.dev>
References: <361779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361779/commits/def5b738ed7b217c707259d10ef9637f9d925141
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b66069df877c80ba505445e5842149ed414f75e7)
---
 nixos/modules/services/web-apps/invoiceplane.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index b60dbe3f7bc3..3b0a17730664 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -226,7 +226,7 @@ in
         options.sites = mkOption {
           type = types.attrsOf (types.submodule siteOpts);
           default = {};
-          description = "Specification of one or more WordPress sites to serve";
+          description = "Specification of one or more InvoicePlane sites to serve";
         };
 
         options.webserver = mkOption {
