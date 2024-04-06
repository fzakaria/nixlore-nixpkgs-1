From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fixup! wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:24 +0000
Message-ID: <302040.patch.4d0b60efa842@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/4d0b60efa84294e0ddbe198abcb28e519bf8e0dc
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/wp/wps-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
index f6fceac41a46..2fda241a645f 100644
--- a/pkgs/by-name/wp/wps-fonts/package.nix
+++ b/pkgs/by-name/wp/wps-fonts/package.nix
@@ -5,7 +5,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "wps-fonts";
-  version = "2017-08-16";
+  version = "0-unstable-2017-08-16";
 
   src = fetchFromGitHub {
     owner = "dv-anomaly";
