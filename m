From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoflann: 1.6.3 -> 1.7.0
Date: Tue, 04 Feb 2025 03:17:49 +0000
Message-ID: <379248.patch.8f7f48d4a30f@nixpkgs.nixlore.dev>
In-Reply-To: <379248@nixpkgs.nixlore.dev>
References: <379248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379248/commits/8f7f48d4a30f94d8c556c329267fe75731263807
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoflann/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanoflann/package.nix b/pkgs/by-name/na/nanoflann/package.nix
index 7c01eda3846b..4ce3d156dd21 100644
--- a/pkgs/by-name/na/nanoflann/package.nix
+++ b/pkgs/by-name/na/nanoflann/package.nix
@@ -7,14 +7,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.6.3";
+  version = "1.7.0";
   pname = "nanoflann";
 
   src = fetchFromGitHub {
     owner = "jlblancoc";
     repo = "nanoflann";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vtf/dkgvpeLvwtM5KMd23pOn1rye5tAJapYTAiDu9Ow=";
+    hash = "sha256-tYLKpoqI9uqM9JZo2j6n1NqRJzn9gh/6G1BaelQOJYs=";
   };
 
   nativeBuildInputs = [ cmake ];
