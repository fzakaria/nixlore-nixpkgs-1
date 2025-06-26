From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.tdom: 0.9.5 -> 0.9.6
Date: Thu, 26 Jun 2025 16:54:22 +0000
Message-ID: <420282.patch.c8615e54e1fc@nixpkgs.nixlore.dev>
In-Reply-To: <420282@nixpkgs.nixlore.dev>
References: <420282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420282/commits/c8615e54e1fcd901db972b161bf7e03162cd390e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/td/tdom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/td/tdom/package.nix b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
index 38ac7acfbcf0..12d9290417af 100644
--- a/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
+++ b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
@@ -9,11 +9,11 @@
 
 mkTclDerivation rec {
   pname = "tdom";
-  version = "0.9.5";
+  version = "0.9.6";
 
   src = fetchzip {
     url = "http://tdom.org/downloads/tdom-${version}-src.tgz";
-    hash = "sha256-WjXIVnz+1Z59fQHMHXzQaIRRwfiBHMTBq/p2alGF+Po=";
+    hash = "sha256-zN855tb9JQUtcB7K1DeAjUBrqhoNH44KbeHwp3qewqw=";
   };
 
   buildInputs = [
