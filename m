From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sea-orm-cli: add changelog url
Date: Sun, 11 May 2025 17:00:06 +0000
Message-ID: <406221.patch.ab82e79c9fcb@nixpkgs.nixlore.dev>
In-Reply-To: <406221@nixpkgs.nixlore.dev>
References: <406221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406221/commits/ab82e79c9fcb90113cceaf715a1d20d50eb4f3d9
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sea-orm-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sea-orm-cli/package.nix b/pkgs/by-name/se/sea-orm-cli/package.nix
index 3848ae259465..c1b64bf81f6d 100644
--- a/pkgs/by-name/se/sea-orm-cli/package.nix
+++ b/pkgs/by-name/se/sea-orm-cli/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     mainProgram = "sea-orm-cli";
     homepage = "https://www.sea-ql.org/SeaORM";
+    changelog = "https://github.com/SeaQL/sea-orm/releases/tag/${finalAttrs.version}";
     description = "Command line utility for SeaORM";
     license = with lib.licenses; [
       mit # or
