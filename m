From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yed: 3.25 -> 3.25.1
Date: Thu, 06 Mar 2025 03:40:41 +0000
Message-ID: <387486.patch.debd3957376f@nixpkgs.nixlore.dev>
In-Reply-To: <387486@nixpkgs.nixlore.dev>
References: <387486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387486/commits/debd3957376f1aa6296e17f3d6e1e5598e28c2a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yed/package.nix b/pkgs/by-name/ye/yed/package.nix
index 0665320956b2..c2cc887fa3b0 100644
--- a/pkgs/by-name/ye/yed/package.nix
+++ b/pkgs/by-name/ye/yed/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation rec {
   pname = "yEd";
-  version = "3.25";
+  version = "3.25.1";
 
   src = fetchzip {
     # to update: archive https://www.yworks.com/resources/yed/demo/yEd-${version}.zip
     url = "https://web.archive.org/web/20250212125159/https://www.yworks.com/resources/yed/demo/yEd-${version}.zip";
-    sha256 = "sha256-6Z24XmFPK+aomO7hImN4AdN08kjOsyn9PvHToyQj8sk=";
+    sha256 = "sha256-CDciM2IW+nocbFMVmTXMWh2eYcDAMZ+lxsg/Rb7KRgo=";
   };
 
   nativeBuildInputs = [
