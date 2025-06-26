From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mandelbulber: 2.33 -> 2.34
Date: Thu, 26 Jun 2025 00:23:09 +0000
Message-ID: <420077.patch.632d991c980b@nixpkgs.nixlore.dev>
In-Reply-To: <420077@nixpkgs.nixlore.dev>
References: <420077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420077/commits/632d991c980be234ac9c030fa5b95d92e2978d1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mandelbulber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mandelbulber/package.nix b/pkgs/by-name/ma/mandelbulber/package.nix
index 18e83eebb1fd..ce6909519739 100644
--- a/pkgs/by-name/ma/mandelbulber/package.nix
+++ b/pkgs/by-name/ma/mandelbulber/package.nix
@@ -20,13 +20,13 @@ assert withOpenCL -> ocl-icd != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mandelbulber";
-  version = "2.33";
+  version = "2.34";
 
   src = fetchFromGitHub {
     owner = "buddhi1980";
     repo = "mandelbulber2";
     rev = finalAttrs.version;
-    sha256 = "sha256-3PPgH9E+k2DFm8ib1bmvTsllQ9kYi3oLDwPHcs1Otac=";
+    sha256 = "sha256-FrJ5X7dZgciEsInfzW45+CenAdtTRmLInRo6OLvhdB8=";
   };
 
   nativeBuildInputs = [
