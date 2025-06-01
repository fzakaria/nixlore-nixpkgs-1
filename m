From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cromite: 137.0.7151.44 -> 137.0.7151.56
Date: Sun, 01 Jun 2025 09:50:44 +0000
Message-ID: <412893.patch.e4470dcd059e@nixpkgs.nixlore.dev>
In-Reply-To: <412893@nixpkgs.nixlore.dev>
References: <412893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412893/commits/e4470dcd059e93091e19895b56821f8cc4b22cbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cromite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/cromite/package.nix b/pkgs/by-name/cr/cromite/package.nix
index 93af344c49bb..06583fdd9558 100644
--- a/pkgs/by-name/cr/cromite/package.nix
+++ b/pkgs/by-name/cr/cromite/package.nix
@@ -169,12 +169,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cromite";
-  version = "137.0.7151.44";
-  commit = "1abdac0aff0916b1e4a4bd52f1896eec00834262";
+  version = "137.0.7151.56";
+  commit = "b4f8d96284c854cbe6448d2e30ee5a30ce3f0b82";
 
   src = fetchurl {
     url = "https://github.com/uazo/cromite/releases/download/v${finalAttrs.version}-${finalAttrs.commit}/chrome-lin64.tar.gz";
-    hash = "sha256-33GS4uD3RJHy9M0S5TRB6kRb1SZR+ABLyOR1oeVLQto=";
+    hash = "sha256-f53Xh6xvk5Z8tkg/SUZS+plO3a7Qvn6ff2Soj7Dvvqw=";
   };
 
   # With strictDeps on, some shebangs were not being patched correctly
