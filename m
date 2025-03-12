From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfs2-utils: 3.6.0 -> 3.6.1
Date: Wed, 12 Mar 2025 06:44:00 +0000
Message-ID: <389157.patch.2c8b41cdce22@nixpkgs.nixlore.dev>
In-Reply-To: <389157@nixpkgs.nixlore.dev>
References: <389157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389157/commits/2c8b41cdce223edfbc353f9a9455601e2591fdf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfs2-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gfs2-utils/package.nix b/pkgs/by-name/gf/gfs2-utils/package.nix
index af183d726ac7..e20818abfae4 100644
--- a/pkgs/by-name/gf/gfs2-utils/package.nix
+++ b/pkgs/by-name/gf/gfs2-utils/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gfs2-utils";
-  version = "3.6.0";
+  version = "3.6.1";
 
   src = fetchurl {
     url = "https://pagure.io/gfs2-utils/archive/${version}/gfs2-utils-${version}.tar.gz";
-    hash = "sha256-1+wgG8HEB3ic/hyLDY+JaPElqicHrSsS2AUBq6kh3sc=";
+    hash = "sha256-VxvjRwPeWiImeJsSV7IJFrH0AvqD+IPgt22u9Gbqk4I=";
   };
 
   outputs = [
