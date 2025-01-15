From: "Kilgarragh" <tomp.newbern@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] dm-media-converter: change to libsForQt5.libqtpas
Date: Wed, 15 Jan 2025 03:03:11 +0000
Message-ID: <373921.patch.08b177e66f09@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/08b177e66f093e67cc0f80aca466c06e04572da7
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dm-media-converter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dm-media-converter/package.nix b/pkgs/by-name/dm/dm-media-converter/package.nix
index 3c7ddf740f7f..5168f03fbd94 100644
--- a/pkgs/by-name/dm/dm-media-converter/package.nix
+++ b/pkgs/by-name/dm/dm-media-converter/package.nix
@@ -3,7 +3,7 @@
   fetchurl,
   ffmpeg,
   lib,
-  libqt5pas,
+  libsForQt5,
   libX11,
   makeDesktopItem,
   numactl,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libqt5pas
+    libsForQt5.libqtpas
     libX11
     ffmpeg
     qtbase
