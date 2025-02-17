From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-standardized-errors: fix patch url
Date: Mon, 17 Feb 2025 20:47:33 +0000
Message-ID: <382925.patch.38f778cec223@nixpkgs.nixlore.dev>
In-Reply-To: <382925@nixpkgs.nixlore.dev>
References: <382925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382925/commits/38f778cec223f996d618bb8e34919e594df3adb7
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-standardized-errors/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-standardized-errors/default.nix b/pkgs/development/python-modules/drf-standardized-errors/default.nix
index c20114c2542f..484e5c12325c 100644
--- a/pkgs/development/python-modules/drf-standardized-errors/default.nix
+++ b/pkgs/development/python-modules/drf-standardized-errors/default.nix
@@ -28,8 +28,8 @@ buildPythonPackage rec {
   patches = [
     # fix test_openapi_utils test
     (fetchpatch {
-      url = "https://github.com/ghazi-git/drf-standardized-errors/pull/96/commits/4a2b1be3c97cd6db50543e6ff0303c0df0731d8a.patch";
-      hash = "sha256-8+zVzBX7yDGfpsyvj61auqV+zdG6mIyj2LtR3D8l4jc=";
+      url = "https://github.com/ghazi-git/drf-standardized-errors/commit/dbc37d4228bdefa858ab299517097d6e52a0b698.patch";
+      hash = "sha256-CZTBmhAFKODGLiN2aQNKMaR8VyKs0H55Tzu4Rh6X9R8=";
     })
   ];
 
