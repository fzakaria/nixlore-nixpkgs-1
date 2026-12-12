From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.docutils: 0.23 -> 0.23.1
Date: Sat, 12 Dec 2026 15:19:28 +0000
Message-ID: <601400.patch.e189f54dc36d@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e189f54dc36df1ea980cf69933ba010066d43fc1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151928.fVajNXBrIwr7gY5MjbXaSsfCl-LnOVGkwwvux5vvIiQ@z>

Changelog: https://sourceforge.net/projects/docutils/files/docutils/0.23.1
---
 pkgs/development/python-modules/docutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index fba947558b4a..72d0155dce70 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -13,12 +13,12 @@
 let
   self = buildPythonPackage rec {
     pname = "docutils";
-    version = "0.23";
+    version = "0.23.1";
     pyproject = true;
 
     src = fetchurl {
       url = "mirror://sourceforge/docutils/docutils-${version}.tar.gz";
-      hash = "sha256-dG9QYDIlESgKHlDrdoRu1r8jQphLKsBNxCyqGo14eZ4=";
+      hash = "sha256-ioOsiBDkEii28g6WoYOr0kYKF1f3jiYD49SzH+fSliI=";
     };
 
     build-system = [ flit-core_3 ];
