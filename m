From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team: remove `garbas` from marketing team
Date: Wed, 26 Mar 2025 10:40:04 +0000
Message-ID: <393365.patch.28ff8979f037@nixpkgs.nixlore.dev>
In-Reply-To: <393365@nixpkgs.nixlore.dev>
References: <393365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393365/commits/28ff8979f037f8a07c2061037ed0703c4d08022f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixos-homepage/pull/1584
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 61a40c13ac3b..587d63898ea3 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -761,7 +761,6 @@ with lib.maintainers;
 
   marketing = {
     members = [
-      garbas
       tomberek
     ];
     scope = "Marketing of Nix/NixOS/nixpkgs.";
