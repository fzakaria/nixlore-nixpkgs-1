From: "Kilgarragh" <tomp.newbern@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] dm-media-converter: ran nixfmt
Date: Wed, 15 Jan 2025 03:03:01 +0000
Message-ID: <373921.patch.fbdb33180821@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/fbdb33180821b325cd867b441a193f57451cd513
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgot to do this intitially, failed to pass github test
---
 pkgs/applications/video/dm-media-converter/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix
index f750bbde5b86..eb8924cff201 100644
--- a/pkgs/applications/video/dm-media-converter/default.nix
+++ b/pkgs/applications/video/dm-media-converter/default.nix
@@ -45,15 +45,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-
-
   meta = with lib; {
     description = "Cross-platform FFmpeg frontend (GUI) exposing some of its features.";
     homepage = "https://sites.google.com/site/dmsimpleapps";
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [
-      kilgarragh
-    ];
+    maintainers = with maintainers; [ kilgarragh ];
     platforms = [ "x86_64-linux" ];
   };
 }
