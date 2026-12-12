From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: 2.9.0 -> 2.10.0
Date: Sat, 12 Dec 2026 10:06:07 +0000
Message-ID: <601232.patch.e3d978aba871@nixpkgs.nixlore.dev>
In-Reply-To: <601232@nixpkgs.nixlore.dev>
References: <601232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601232/commits/e3d978aba871086c4f90e01183abf4c703a959c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
index d3a83295d3d3..cab6c6cb9341 100644
--- a/pkgs/by-name/ve/vermouth/package.nix
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vermouth";
-  version = "2.9.0";
+  version = "2.10.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dekomote";
     repo = "vermouth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5EZMNeu0CbLetsCTjwf5qXPscCZ10p5HIlSpNFQ63tg=";
+    hash = "sha256-G7//CpWN6Rr7IBH+/dxQ/L14iABlUpkvYEbv4F08BYs=";
   };
 
   nativeBuildInputs = [
