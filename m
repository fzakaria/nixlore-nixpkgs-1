From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] picard: add `paveloom` to maintainers
Date: Tue, 13 Aug 2024 18:03:43 +0000
Message-ID: <334446.patch.33bf5971750c@nixpkgs.nixlore.dev>
In-Reply-To: <334446@nixpkgs.nixlore.dev>
References: <334446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334446/commits/33bf5971750cc7816237709e79fa5f9cee8c61b0
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 14ae4fd88791..d88fa51c4b5c 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -84,8 +84,8 @@ pythonPackages.buildPythonApplication rec {
     homepage = "https://picard.musicbrainz.org";
     changelog = "https://picard.musicbrainz.org/changelog";
     description = "Official MusicBrainz tagger";
-    mainProgram = "picard";
     license = licenses.gpl2Plus;
-    platforms = platforms.all;
+    mainProgram = "picard";
+    maintainers = with maintainers; [ paveloom ];
   };
 }
