From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wofi-power-menu: add meta.changelog
Date: Mon, 20 Jan 2025 07:43:46 +0000
Message-ID: <375270.patch.65779f98dcaa@nixpkgs.nixlore.dev>
In-Reply-To: <375270@nixpkgs.nixlore.dev>
References: <375270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375270/commits/65779f98dcaa7053f93bec7c6be75adc0eb1b266
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wofi-power-menu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wo/wofi-power-menu/package.nix b/pkgs/by-name/wo/wofi-power-menu/package.nix
index 5f940441ed88..de9ffda5a384 100644
--- a/pkgs/by-name/wo/wofi-power-menu/package.nix
+++ b/pkgs/by-name/wo/wofi-power-menu/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Highly configurable power menu using the wofi launcher power-menu";
     homepage = "https://github.com/szaffarano/wofi-power-menu";
+    changelog = "https://github.com/szaffarano/wofi-power-menu/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "wofi-power-menu";
