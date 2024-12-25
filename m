From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscayl: 2.11.5 -> 2.15.0
Date: Wed, 25 Dec 2024 15:21:27 +0000
Message-ID: <368145.patch.648a2754ddfc@nixpkgs.nixlore.dev>
In-Reply-To: <368145@nixpkgs.nixlore.dev>
References: <368145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368145/commits/648a2754ddfc06e185e25a15ac2f3d9754855e4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upscayl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upscayl/package.nix b/pkgs/by-name/up/upscayl/package.nix
index d19f3b4b6a9d..358e1cb6ec14 100644
--- a/pkgs/by-name/up/upscayl/package.nix
+++ b/pkgs/by-name/up/upscayl/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "upscayl";
-  version = "2.11.5";
+  version = "2.15.0";
 
   src = fetchurl {
     url = "https://github.com/upscayl/upscayl/releases/download/v${version}/upscayl-${version}-linux.AppImage";
-    hash = "sha256-owxSm8t7rHM5ywJPp8sJQ5aAyNKgrbyJY6qFp78/UhM=";
+    hash = "sha256-ZFlFfliby5nneepELc5gi6zaM5FrcBmohit8YlKqgik=";
   };
 
   appimageContents = appimageTools.extractType2 {
