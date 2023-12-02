From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] xearth: improve meta.license
Date: Sat, 02 Dec 2023 10:27:08 +0000
Message-ID: <271624.patch.dca5cd94d9f2@nixpkgs.nixlore.dev>
In-Reply-To: <271624@nixpkgs.nixlore.dev>
References: <271624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271624/commits/dca5cd94d9f2b9959edc3cd868d59f31941580a8
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 428dc289daec1f51162116c158157348289088c0)
---
 pkgs/applications/science/astronomy/xearth/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/astronomy/xearth/default.nix b/pkgs/applications/science/astronomy/xearth/default.nix
index bd92ae01ebb1..7fcc588658ae 100644
--- a/pkgs/applications/science/astronomy/xearth/default.nix
+++ b/pkgs/applications/science/astronomy/xearth/default.nix
@@ -17,14 +17,18 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "sets the X root window to an image of the Earth";
-    homepage = "http://xplanet.org";
+    homepage = "https://xearth.org";
     longDescription =
       '' Xearth  sets  the X root window to an image of the Earth, as seen from your favorite vantage point in space,
          correctly shaded for the current position of the Sun.
          By default, xearth updates the displayed image every  five  minutes.
       '';
     maintainers = [ maintainers.mafo ];
-    license = "xearth";
+    license  = {
+      fullName = "xearth license";
+      url = "https://xearth.org/copyright.html";
+      free = true;
+    };
     platforms=platforms.unix;
   };
 
