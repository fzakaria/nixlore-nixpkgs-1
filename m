From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] services.kanidm: typo fix
Date: Fri, 14 Mar 2025 00:14:45 +0000
Message-ID: <389686.patch.da3cb0863858@nixpkgs.nixlore.dev>
In-Reply-To: <389686@nixpkgs.nixlore.dev>
References: <389686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389686/commits/da3cb08638582e6af2dba461816a33ef6e700d2b
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 3fd252086518..45c0cd8cf300 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -795,7 +795,7 @@ in
               attrNames oauth2Cfg.scopeMaps
             )
           ))
-          ++ (optionals (cfg.provision.extraJsonFile == null) (
+          ++ (optional (cfg.provision.extraJsonFile == null) (
             assertGroupsKnown "services.kanidm.provision.systems.oauth2.${oauth2}.supplementaryScopeMaps" (
               attrNames oauth2Cfg.supplementaryScopeMaps
             )
