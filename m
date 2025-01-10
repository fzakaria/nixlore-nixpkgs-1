From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-cpp: pin Boost 1.86
Date: Fri, 10 Jan 2025 22:14:14 +0000
Message-ID: <372767.patch.4d419c4b9323@nixpkgs.nixlore.dev>
In-Reply-To: <372767@nixpkgs.nixlore.dev>
References: <372767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372767/commits/4d419c4b932398f274bae21171c58d49bafaba01
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus-cpp/package.nix b/pkgs/by-name/db/dbus-cpp/package.nix
index 96086f64dcfb..b9ab77c35dd5 100644
--- a/pkgs/by-name/db/dbus-cpp/package.nix
+++ b/pkgs/by-name/db/dbus-cpp/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   gitUpdater,
   testers,
-  boost,
+  boost186,
   cmake,
   dbus,
   doxygen,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    boost186 # uses boost/asio/io_service.hpp
     lomiri.cmake-extras
     dbus
     libxml2
