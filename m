From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelorama: 1.1.1 -> 1.1.2
Date: Wed, 02 Jul 2025 13:37:52 +0000
Message-ID: <421791.patch.35e4d829543d@nixpkgs.nixlore.dev>
In-Reply-To: <421791@nixpkgs.nixlore.dev>
References: <421791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421791/commits/35e4d829543db7d818a8a5980fae0ab76ad1150d
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/Orama-Interactive/Pixelorama/releases/tag/v1.1.2
Diff:
https://github.com/Orama-Interactive/Pixelorama/compare/v1.1.1...v1.1.2
---
 pkgs/by-name/pi/pixelorama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
index 2247cfd5c9d8..48ac5e841490 100644
--- a/pkgs/by-name/pi/pixelorama/package.nix
+++ b/pkgs/by-name/pi/pixelorama/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixelorama";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "Orama-Interactive";
     repo = "Pixelorama";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HXCfZ/ePqEMnaEN+fxGVoaFWsO1isTAyYoRpLY6opRg=";
+    hash = "sha256-ZPPS9fc0XOvT3JqJ2BwSOc11zhT0aeYdRc5NxXb05fE=";
   };
 
   strictDeps = true;
