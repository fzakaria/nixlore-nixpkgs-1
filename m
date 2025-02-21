From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex: 1.41.3.9314-a0bfb8370 -> 1.41.4.9463-630c9f557
Date: Fri, 21 Feb 2025 22:39:45 +0000
Message-ID: <384063.patch.cdd76d7b2619@nixpkgs.nixlore.dev>
In-Reply-To: <384063@nixpkgs.nixlore.dev>
References: <384063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384063/commits/cdd76d7b261945b2d05f13e850386931a0244005
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/raw.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
index 16f3fe523359..738d06a37316 100644
--- a/pkgs/servers/plex/raw.nix
+++ b/pkgs/servers/plex/raw.nix
@@ -14,7 +14,7 @@
 # server, and the FHS userenv and corresponding NixOS module should
 # automatically pick up the changes.
 stdenv.mkDerivation rec {
-  version = "1.41.3.9314-a0bfb8370";
+  version = "1.41.4.9463-630c9f557";
   pname = "plexmediaserver";
 
   # Fetch the source
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
     if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_arm64.deb";
-        sha256 = "0dx39rx2n5z29c8bsdza3fpz6dxz9w2f0ay4x9j6x4aqflrcql1i";
+        sha256 = "sha256-WmY/naJt05H89TPuQZfodjjZWRZiSYJjcXVqK7mjLu4=";
       }
     else
       fetchurl {
         url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_amd64.deb";
-        sha256 = "0cpwpig0wmb8p6d3l1izp06dyv5ry2qd7vjq7d6dn080099pmvcj";
+        sha256 = "sha256-qhTwH/Dm8JEjmBZTwR5D//pxMFcZ4OI6jhbOSRStkYA=";
       };
 
   outputs = [
