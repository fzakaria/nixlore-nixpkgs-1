From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geomyidae: 0.69 -> 0.96
Date: Mon, 02 Dec 2024 10:37:30 +0000
Message-ID: <361046.patch.669f77b1976c@nixpkgs.nixlore.dev>
In-Reply-To: <361046@nixpkgs.nixlore.dev>
References: <361046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361046/commits/669f77b1976cc14879d875f1570d739c564cd715
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geomyidae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geomyidae/package.nix b/pkgs/by-name/ge/geomyidae/package.nix
index 949150ea5f7e..994ed46c2fc8 100644
--- a/pkgs/by-name/ge/geomyidae/package.nix
+++ b/pkgs/by-name/ge/geomyidae/package.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   pname = "geomyidae";
-  version = "0.69";
+  version = "0.96";
 
   src = fetchurl {
     url = "gopher://bitreich.org/9/scm/geomyidae/tag/geomyidae-v${version}.tar.gz";
-    hash = "sha256-C0mAjyS2wZVipXP/sKxa/d7gDyYQ/MvmwqQ/QMzmcRE=";
+    hash = "sha256-O6zccrz5qrtvafNQvM50U2JfG42LAWJJ/DXfiDKh4dc=";
   };
 
   buildInputs = [ libressl ];
