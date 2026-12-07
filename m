From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imagemagick: 7.1.2-36 -> 7.1.2-37
Date: Mon, 07 Dec 2026 07:54:31 +0000
Message-ID: <598650.patch.3d68e153e65d@nixpkgs.nixlore.dev>
In-Reply-To: <598650@nixpkgs.nixlore.dev>
References: <598650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598650/commits/3d68e153e65d265394d9a275c9847cefd2dda25a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207075431.kH1P-ybe2NAHEMorvKqUIMlMvbjUIMA4p2Ym5OYW8DY@z>

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-36...7.1.2-37

Changelog: https://github.com/ImageMagick/Website/blob/main/docs/changelog/index.md
---
 pkgs/by-name/im/imagemagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 941e1e1adadb..489851595e9d 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -69,13 +69,13 @@ assert libraqmSupport -> freetypeSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imagemagick";
-  version = "7.1.2-36";
+  version = "7.1.2-37";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     tag = finalAttrs.version;
-    hash = "sha256-yoyMyk6sDEF2Ee5Q60gZw6G7zKOr59ktE24wbg1KK4o=";
+    hash = "sha256-pHnh/LzyxTYIkvrBu4L4ZsnWA1ZmnSPNyVjNYSvwLas=";
   };
 
   outputs = [
