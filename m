From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwpg: 0.3.4 -> 0.3.5
Date: Fri, 11 Dec 2026 15:39:22 +0000
Message-ID: <600856.patch.eeaa07309b97@nixpkgs.nixlore.dev>
In-Reply-To: <600856@nixpkgs.nixlore.dev>
References: <600856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600856/commits/eeaa07309b97b7f1d1d3ba24f3fd5e11bf7106eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwpg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwpg/package.nix b/pkgs/by-name/li/libwpg/package.nix
index 513c44a2df89..1495475a73f3 100644
--- a/pkgs/by-name/li/libwpg/package.nix
+++ b/pkgs/by-name/li/libwpg/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwpg";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/libwpg/libwpg-${finalAttrs.version}.tar.xz";
-    hash = "sha256-tV/alEDR4HBjDrJIfYuGl89BLCFKJ8runfac7HwATeM=";
+    hash = "sha256-yHeokEP9i3aD4W3rx49Tv2uwqJlVdawNnlnNE03kTds=";
   };
 
   buildInputs = [
