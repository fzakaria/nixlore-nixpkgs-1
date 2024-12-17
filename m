From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plexamp: 4.11.2 -> 4.11.3
Date: Tue, 17 Dec 2024 00:31:52 +0000
Message-ID: <365734.patch.de701e57169f@nixpkgs.nixlore.dev>
In-Reply-To: <365734@nixpkgs.nixlore.dev>
References: <365734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365734/commits/de701e57169f1c591afc9168e0604ee94e678257
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index bd949f5de67e..d743c0afaef3 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -7,12 +7,12 @@
 
 let
   pname = "plexamp";
-  version = "4.11.2";
+  version = "4.11.3";
 
   src = fetchurl {
     url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
     name = "${pname}-${version}.AppImage";
-    hash = "sha512-cNBupLFHhq7GDoj/QYGsS0UShTKmDpf/JxBZS92VwTCuuBjScTMGF0cETGEYYnvxqv4vf9MSKNY0/HW9CuguaA==";
+    hash = "sha512-cMuuo2kX8tB5nDAHM5yrecpIgJMTAlKiUcgqev+rr/qll8aemPrGCX1SZidoMMrwBx/HI7ahU3FuXgxVF/p+JA==";
   };
 
   appimageContents = appimageTools.extractType2 {
@@ -38,7 +38,7 @@ appimageTools.wrapType2 {
   meta = with lib; {
     description = "Beautiful Plex music player for audiophiles, curators, and hipsters";
     homepage = "https://plexamp.com/";
-    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/76";
+    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/77";
     license = licenses.unfree;
     maintainers = with maintainers; [
       killercup
