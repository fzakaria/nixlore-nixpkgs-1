From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vintagestory: remove gtk2 (#410814)
Date: Wed, 25 Jun 2025 18:49:56 +0000
Message-ID: <420002.patch.068fa9e2d58a@nixpkgs.nixlore.dev>
In-Reply-To: <420002@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002/commits/068fa9e2d58a640986cc31eadb5668bfe784cd3d
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't actually need it
---
 pkgs/by-name/vi/vintagestory/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 05ffce39883f..e61c61e264df 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -5,7 +5,6 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
-  gtk2,
   sqlite,
   openal,
   cairo,
@@ -113,7 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = ./update.sh;
     runtimeLibs = [
-      gtk2
       sqlite
       openal
       cairo
