From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plexamp: 4.11.5 -> 4.12.1
Date: Thu, 17 Apr 2025 03:33:48 +0000
Message-ID: <399370.patch.4ccdd2f4b447@nixpkgs.nixlore.dev>
In-Reply-To: <399370@nixpkgs.nixlore.dev>
References: <399370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399370/commits/4ccdd2f4b447037b1a1c74e01a946072599b75e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index 874936c25042..bc23306cc4e3 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -7,12 +7,12 @@
 
 let
   pname = "plexamp";
-  version = "4.11.5";
+  version = "4.12.1";
 
   src = fetchurl {
     url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
     name = "${pname}-${version}.AppImage";
-    hash = "sha512-j8fPp6JcTB/PwsGgvEGqETZ83mGee1MwR4T9eFcNuoLRtlnudM7c3WDgxhpUdv5Nx3XkcMVnW1fntZYN2sIfzA==";
+    hash = "sha512-iJvUt0jxleW4cC44f75rTtCHg7V+aIBYHHjBVzTqfUQuRFpLY0hj5+bRCMHecjDbYhFW8m10SYfxbnll1tEfrA==";
   };
 
   appimageContents = appimageTools.extractType2 {
@@ -38,7 +38,7 @@ appimageTools.wrapType2 {
   meta = with lib; {
     description = "Beautiful Plex music player for audiophiles, curators, and hipsters";
     homepage = "https://plexamp.com/";
-    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/77";
+    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/78";
     license = licenses.unfree;
     maintainers = with maintainers; [
       killercup
