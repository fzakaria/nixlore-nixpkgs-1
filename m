From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xa: 2.3.14 -> 2.4.0
Date: Fri, 16 Feb 2024 19:57:26 +0000
Message-ID: <289370.patch.2a6d1e950606@nixpkgs.nixlore.dev>
In-Reply-To: <289370@nixpkgs.nixlore.dev>
References: <289370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289370/commits/2a6d1e950606436372bbde329f377e096c1cf2ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/xa/xa.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/xa/xa.nix b/pkgs/development/compilers/xa/xa.nix
index 52be6de0812d..a3cdae90a251 100644
--- a/pkgs/development/compilers/xa/xa.nix
+++ b/pkgs/development/compilers/xa/xa.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xa";
-  version = "2.3.14";
+  version = "2.4.0";
 
   src = fetchurl {
     urls = [
       "https://www.floodgap.com/retrotech/xa/dists/xa-${finalAttrs.version}.tar.gz"
       "https://www.floodgap.com/retrotech/xa/dists/unsupported/xa-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-G5u6vdvY07lBC4UuUKEo7qQeaBM55vdsPoB2+lQg8C4=";
+    hash = "sha256-nlh6DKj/eRAJiAv6Mx9u02k14I75wSOCLKF1KF+MAww=";
   };
 
   nativeCheckInputs = [ perl ];
