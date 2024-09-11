From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openimageio: update owner/repo information
Date: Wed, 11 Sep 2024 20:10:12 +0000
Message-ID: <341241.patch.5c5da2d248d6@nixpkgs.nixlore.dev>
In-Reply-To: <341241@nixpkgs.nixlore.dev>
References: <341241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341241/commits/5c5da2d248d603fd013a196fdb4facec293d5503
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenImageIO/oiio is now redirected to https://github.com/AcademySoftwareFoundation/OpenImageIO
---
 pkgs/development/libraries/openimageio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openimageio/default.nix b/pkgs/development/libraries/openimageio/default.nix
index 5e0b0cbdc04a..51c1f255c326 100644
--- a/pkgs/development/libraries/openimageio/default.nix
+++ b/pkgs/development/libraries/openimageio/default.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   version = "2.5.15.0";
 
   src = fetchFromGitHub {
-    owner = "OpenImageIO";
-    repo = "oiio";
+    owner = "AcademySoftwareFoundation";
+    repo = "OpenImageIO";
     rev = "v${version}";
     hash = "sha256-jtX6IDR/yFn10hf+FxM0s4St9XYxhQ1UlMAsNzOxuio=";
   };
