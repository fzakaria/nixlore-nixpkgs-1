From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] gst_all_1.gst-vaapi: 1.24.7 -> 1.24.9
Date: Sat, 23 Nov 2024 20:39:06 +0000
Message-ID: <358564.patch.d190462b04fe@nixpkgs.nixlore.dev>
In-Reply-To: <358564@nixpkgs.nixlore.dev>
References: <358564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358564/commits/d190462b04fee96ca01e24884f97bbbe4bf6712e
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/vaapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index 2b9c02bbebd2..9296cb5bc54f 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gstreamer-vaapi";
-  version = "1.24.7";
+  version = "1.24.9";
 
   src = fetchurl {
     url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-OqXtnX9LWny2DYsDcNmD1ZOV3lRu52cEQBGA/Q/V7oY=";
+    hash = "sha256-wjc+m01mVVNdNVIH9gCEsPs7KFZv6btModpxRDnaSuE=";
   };
 
   outputs = [
