From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcllib: 1.21 -> 2.0
Date: Sun, 27 Oct 2024 09:36:35 +0000
Message-ID: <351609.patch.0a5ec4984cf4@nixpkgs.nixlore.dev>
In-Reply-To: <351609@nixpkgs.nixlore.dev>
References: <351609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351609/commits/0a5ec4984cf45f8e798700ff01e98f11f53dbfee
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This update needs critcl>=3.3 (updated in the previous commit),
otherwise accelerators won't be built.
---
 pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
index 8ec83df8b6ed..bfccba88fa66 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
@@ -7,11 +7,11 @@
 
 mkTclDerivation rec {
   pname = "tcllib";
-  version = "1.21";
+  version = "2.0";
 
   src = fetchzip {
     url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
-    hash = "sha256-p8thpRpC+9k/LvbBFaSOIpDXuhMlEWhs0qbrjtKcTzQ=";
+    hash = "sha256-LoY6y7p9n1dXk4eSa/HuyA4bIXa0rN7F2OGESk2tROI=";
   };
 
   nativeBuildInputs = lib.optional withCritcl critcl;
