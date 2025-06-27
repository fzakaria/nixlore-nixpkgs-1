From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.tdom: 0.9.5 -> 0.9.6
Date: Fri, 27 Jun 2025 08:27:11 +0000
Message-ID: <420467.patch.0ea8936b3b45@nixpkgs.nixlore.dev>
In-Reply-To: <420467@nixpkgs.nixlore.dev>
References: <420467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420467/commits/0ea8936b3b45f876b06f41f892bedf519a357404
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8615e54e1fcd901db972b161bf7e03162cd390e)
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
