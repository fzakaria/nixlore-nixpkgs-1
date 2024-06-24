From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamPackages.steam-runtime: 0.20240415.84615 -> 0.20240806.97925
Date: Mon, 24 Jun 2024 17:30:09 +0000
Message-ID: <322222.patch.0b465fd8d5c6@nixpkgs.nixlore.dev>
In-Reply-To: <322222@nixpkgs.nixlore.dev>
References: <322222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322222/commits/0b465fd8d5c61472024ac5239b81d32ed0b4b940
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/runtime.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/steam/runtime.nix b/pkgs/games/steam/runtime.nix
index f736ac8daa47..40d4b74bd008 100644
--- a/pkgs/games/steam/runtime.nix
+++ b/pkgs/games/steam/runtime.nix
@@ -8,11 +8,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   pname = "steam-runtime";
   # from https://repo.steampowered.com/steamrt-images-scout/snapshots/latest-steam-client-general-availability/VERSION.txt
-  version = "0.20240415.84615";
+  version = "0.20240806.97925";
 
   src = fetchurl {
     url = "https://repo.steampowered.com/steamrt-images-scout/snapshots/${finalAttrs.version}/steam-runtime.tar.xz";
-    hash = "sha256-C8foNnIVA+O4YwuCrIf9N6Lr/GlApPVgZsYgi+3OZUE=";
+    hash = "sha256-2P9k0VQyrBQL5VENl/sb+Ryn7zMkvLeiZL89GajXuw0=";
     name = "scout-runtime-${finalAttrs.version}.tar.gz";
   };
 
