From: "Squawkykaka" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Update pkgs/by-name/pa/pakku/package.nix
Date: Fri, 14 Mar 2025 22:16:43 +0000
Message-ID: <389959.patch.b6e444efa60a@nixpkgs.nixlore.dev>
In-Reply-To: <389959@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959/commits/b6e444efa60ac62311fb64cacf4b4c2d8aed9444
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>
---
 pkgs/by-name/pa/pakku/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index cab44df67a91..6e31d9696282 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation {
   meta = {
     description = "A multiplatform modpack manager for Minecraft: Java Edition. Create modpacks for CurseForge, Modrinth or both simultaneously";
     homepage = "https://github.com/juraj-hrivnak/Pakku";
+    changelog = "https://github.com/juraj-hrivnak/Pakku/releases/tag/v${version}";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
