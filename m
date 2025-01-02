From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdsk: 1.5.20 -> 1.5.21
Date: Thu, 02 Jan 2025 12:58:59 +0000
Message-ID: <370223.patch.86c8670bed00@nixpkgs.nixlore.dev>
In-Reply-To: <370223@nixpkgs.nixlore.dev>
References: <370223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370223/commits/86c8670bed003e43b3523459a15ced3d2e84f70a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdsk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdsk/package.nix b/pkgs/by-name/li/libdsk/package.nix
index a2041ee70b76..4fd1a7391b86 100644
--- a/pkgs/by-name/li/libdsk/package.nix
+++ b/pkgs/by-name/li/libdsk/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libdsk";
-  version = "1.5.20";
+  version = "1.5.21";
 
   src = fetchurl {
     url = "https://www.seasip.info/Unix/LibDsk/${pname}-${version}.tar.gz";
-    sha256 = "sha256-/ivN4+Oe0N6VmhWTfdDU48NcQLSIVAAtqzzi6DdlAZ0=";
+    sha256 = "sha256-uDRwFS2oF1k/m4biJvkxq+cacB1QlefM0T5bC2h1dd4=";
   };
 
   meta = with lib; {
