From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway-wallet: 5.17.0 -> 5.17.10
Date: Mon, 26 Aug 2024 14:30:27 +0000
Message-ID: <337481.patch.8e0e4406d984@nixpkgs.nixlore.dev>
In-Reply-To: <337481@nixpkgs.nixlore.dev>
References: <337481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337481/commits/8e0e4406d98463b0f81369cc72dacf446e638e11
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway-wallet/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway-wallet/package.nix b/pkgs/by-name/ra/railway-wallet/package.nix
index 6afa77779fe8..a74930721803 100644
--- a/pkgs/by-name/ra/railway-wallet/package.nix
+++ b/pkgs/by-name/ra/railway-wallet/package.nix
@@ -3,14 +3,13 @@
   appimageTools,
   fetchurl,
 }:
-
 appimageTools.wrapType2 rec {
   pname = "railway-wallet";
-  version = "5.17.0";
+  version = "5.17.10";
 
   src = fetchurl {
     url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-linux-x86_64.AppImage";
-    hash = "sha256-6IBVbBkYJ6Qsh87sVbx/SKRC43M9D7RElBuOo+5MA14=";
+    hash = "sha256-dTvoX+wC/LfSPU7/Cftkqm6fvNwzwvMzizxGgTLOJgw=";
   };
 
   meta = {
