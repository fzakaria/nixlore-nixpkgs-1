From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] links2: 2.29 -> 2.30
Date: Thu, 17 Oct 2024 07:08:05 +0000
Message-ID: <349222.patch.db737d13aea1@nixpkgs.nixlore.dev>
In-Reply-To: <349222@nixpkgs.nixlore.dev>
References: <349222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349222/commits/db737d13aea135e795512e051d78a159f69ea8ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/links2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/links2/default.nix b/pkgs/applications/networking/browsers/links2/default.nix
index 12968f2f56cf..6680033e6831 100644
--- a/pkgs/applications/networking/browsers/links2/default.nix
+++ b/pkgs/applications/networking/browsers/links2/default.nix
@@ -8,12 +8,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.29";
+  version = "2.30";
   pname = "links2";
 
   src = fetchurl {
     url = "http://links.twibright.com/download/links-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-IqqWwLOOGm+PftnXpBZ6R/w3JGCXdZ72BZ7Pj56teZg=";
+    hash = "sha256-xGMca1oRUnzcPLeHL8I7fyslwrAh1Za+QQ2ttAMV8WY=";
   };
 
   buildInputs =
