From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] gst_all_1.gst-editing-services: 1.24.7 -> 1.24.9
Date: Sat, 23 Nov 2024 20:39:04 +0000
Message-ID: <358564.patch.cf85e9858701@nixpkgs.nixlore.dev>
In-Reply-To: <358564@nixpkgs.nixlore.dev>
References: <358564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358564/commits/cf85e9858701bbf8d50676f5a2308d293691709b
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/ges/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
index 786f449054bc..6078a6b0d717 100644
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ b/pkgs/development/libraries/gstreamer/ges/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gst-editing-services";
-  version = "1.24.7";
+  version = "1.24.9";
 
   outputs = [
     "out"
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-sjzDEqI/q3F+S2A/ByvkIJhPucndIHfiBraqmxHfKdg=";
+    hash = "sha256-B1BuU77GxU7B36pQM7rY30LS8hdFGCK0yL94PviicBI=";
   };
 
   nativeBuildInputs = [
