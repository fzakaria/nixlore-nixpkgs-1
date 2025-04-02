From: "Kristian Karl" <kristian.hermann.karl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to 1.2.56.502
Date: Wed, 02 Apr 2025 06:35:04 +0000
Message-ID: <395391.patch.57f5429c44a0@nixpkgs.nixlore.dev>
In-Reply-To: <395391@nixpkgs.nixlore.dev>
References: <395391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395391/commits/57f5429c44a0a1b4731ab42cbb78888f3c1d70a8
X-GitHub-Login: KristianKarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest version at snapcraft.io of the Spotify client: 1.2.56.502.ga68d2d4f
---
 pkgs/by-name/sp/spotify/linux.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 7fb0949c93d1..0e22315fa34c 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -52,14 +52,14 @@ let
   # If an update breaks things, one of those might have valuable info:
   # https://aur.archlinux.org/packages/spotify/
   # https://community.spotify.com/t5/Desktop-Linux
-  version = "1.2.48.405.gf2c48e6f";
+  version = "1.2.56.502.ga68d2d4f";
   # To get the latest stable revision:
   # curl -H 'X-Ubuntu-Series: 16' 'https://api.snapcraft.io/api/v1/snaps/details/spotify?channel=stable' | jq '.download_url,.version,.last_updated'
   # To get general information:
   # curl -H 'Snap-Device-Series: 16' 'https://api.snapcraft.io/v2/snaps/info/spotify' | jq '.'
   # More examples of api usage:
   # https://github.com/canonical-websites/snapcraft.io/blob/master/webapp/publisher/snaps/views.py
-  rev = "80";
+  rev = "84";
 
   deps = [
     alsa-lib
@@ -126,7 +126,7 @@ stdenv.mkDerivation {
   src = fetchurl {
     name = "spotify-${version}-${rev}.snap";
     url = "https://api.snapcraft.io/api/v1/snaps/download/pOBIoZ2LrCB3rDohMxoYGnbN14EHOgD7_${rev}.snap";
-    hash = "sha512-Ej9SEhZhssQiH1srcgUW5lQuUNg+htudV7mcnK6o0pW5PiBYZ6qOPEIZ/1tZzD9xkUJ8hCq08fJMB8NQ12KXMg==";
+    hash = "sha512-lkJ9WJpFn71Z0yGOY3HybdgqbMTJCX7OKOB5w+weNkuYVXd+i09MPKL9kIozBP4d2istJnGlNkQL1wvQJwVE0w==";
   };
 
   nativeBuildInputs = [
