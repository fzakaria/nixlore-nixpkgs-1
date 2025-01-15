From: "Kilgarragh" <126100118+Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Update pkgs/applications/video/dm-media-converter/default.nix
Date: Wed, 15 Jan 2025 03:03:02 +0000
Message-ID: <373921.patch.ca79917cf782@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/ca79917cf782c8977a4f39325d130e646b1ea0fd
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/applications/video/dm-media-converter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix
index eb8924cff201..d4914949ce41 100644
--- a/pkgs/applications/video/dm-media-converter/default.nix
+++ b/pkgs/applications/video/dm-media-converter/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Cross-platform FFmpeg frontend (GUI) exposing some of its features.";
+    description = "Cross-platform FFmpeg GUI supporting many common encoding options";
     homepage = "https://sites.google.com/site/dmsimpleapps";
     license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [ kilgarragh ];
