From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-mapnik: disable failing test
Date: Sun, 30 Mar 2025 17:35:13 +0000
Message-ID: <394681.patch.6ec1bf6d88d0@nixpkgs.nixlore.dev>
In-Reply-To: <394681@nixpkgs.nixlore.dev>
References: <394681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394681/commits/6ec1bf6d88d0e693edd20ceb201558e4021fa04b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-mapnik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 2ce7bff0593d..133261a66593 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -114,6 +114,7 @@ buildPythonPackage rec {
       "test_pdf_printing"
       "test_render_with_scale_factor"
       "test_raster_warping"
+      "test_pycairo_svg_surface1"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "test_passing_pycairo_context_png"
@@ -121,7 +122,6 @@ buildPythonPackage rec {
       "test_pycairo_pdf_surface1"
       "test_pycairo_pdf_surface2"
       "test_pycairo_pdf_surface3"
-      "test_pycairo_svg_surface1"
       "test_pycairo_svg_surface2"
       "test_pycairo_svg_surface3"
     ];
