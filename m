From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/rmfakecloud: remove outdated note about webui not included
Date: Mon, 18 Nov 2024 14:02:12 +0000
Message-ID: <356963.patch.64a13b7609c4@nixpkgs.nixlore.dev>
In-Reply-To: <356963@nixpkgs.nixlore.dev>
References: <356963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356963/commits/64a13b7609c484677582f2758d6b4e44ddb50679
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the webui has been built by default for a while
---
 nixos/modules/services/misc/rmfakecloud.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
index 6fa08bcb2ec3..d19a9969a3ff 100644
--- a/nixos/modules/services/misc/rmfakecloud.nix
+++ b/nixos/modules/services/misc/rmfakecloud.nix
@@ -17,13 +17,7 @@ in
     services.rmfakecloud = {
       enable = mkEnableOption "rmfakecloud remarkable self-hosted cloud";
 
-      package = mkPackageOption pkgs "rmfakecloud" {
-        extraDescription = ''
-          ::: {.note}
-          The default does not include the web user interface.
-          :::
-        '';
-      };
+      package = mkPackageOption pkgs "rmfakecloud" { };
 
       storageUrl = mkOption {
         type = types.str;
