From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiconv-darwin: 99 -> 102
Date: Mon, 29 Jul 2024 23:30:27 +0000
Message-ID: <330958.patch.a206dbf1c01e@nixpkgs.nixlore.dev>
In-Reply-To: <330958@nixpkgs.nixlore.dev>
References: <330958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330958/commits/a206dbf1c01ecf2258556dcc5e5d7d9524c29506
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/libiconv/compare/libiconv-99...libiconv-102
---
 pkgs/by-name/li/libiconv-darwin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libiconv-darwin/package.nix b/pkgs/by-name/li/libiconv-darwin/package.nix
index 5792568852ff..a89564bbb910 100644
--- a/pkgs/by-name/li/libiconv-darwin/package.nix
+++ b/pkgs/by-name/li/libiconv-darwin/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libiconv";
-  version = "99";
+  version = "102";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple-oss-distributions";
     repo = "libiconv";
     rev = "libiconv-${finalAttrs.version}";
-    hash = "sha256-TGt6rsU52ztfW2rCqwnhMAExLbexI/59IoDOGY+XGu0=";
+    hash = "sha256-Us33gtElybZdA63sLIL0RvFANRH4tropVTgrzoYOMJ4=";
   };
 
   setupHooks =
