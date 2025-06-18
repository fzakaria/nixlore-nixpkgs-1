From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mandelbulber: 2.32 -> 2.33
Date: Wed, 18 Jun 2025 21:54:51 +0000
Message-ID: <417971.patch.2cf6f62eb545@nixpkgs.nixlore.dev>
In-Reply-To: <417971@nixpkgs.nixlore.dev>
References: <417971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417971/commits/2cf6f62eb5459dc296c0566b2cbbe9828198a3b2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/buddhi1980/mandelbulber2/compare/2.32...2.33
Release notes: https://github.com/buddhi1980/mandelbulber2/releases/tag/2.33
---
 pkgs/applications/graphics/mandelbulber/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/mandelbulber/default.nix b/pkgs/applications/graphics/mandelbulber/default.nix
index e57017bb6a34..c00ba7439514 100644
--- a/pkgs/applications/graphics/mandelbulber/default.nix
+++ b/pkgs/applications/graphics/mandelbulber/default.nix
@@ -17,13 +17,13 @@ assert withOpenCL -> ocl-icd != null;
 
 stdenv.mkDerivation rec {
   pname = "mandelbulber";
-  version = "2.32";
+  version = "2.33";
 
   src = fetchFromGitHub {
     owner = "buddhi1980";
     repo = "mandelbulber2";
     rev = version;
-    sha256 = "sha256-amNNRuuk7qtcyXUVLEW71yEETExgKw48HeQQyxbi8BE=";
+    sha256 = "sha256-3PPgH9E+k2DFm8ib1bmvTsllQ9kYi3oLDwPHcs1Otac=";
   };
 
   nativeBuildInputs = [
