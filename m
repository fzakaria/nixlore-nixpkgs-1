From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.multiscale-spatial-image: 1.0.1 -> 2.0.0
Date: Sat, 02 Nov 2024 07:24:51 +0000
Message-ID: <353062.patch.dcaa6ad09115@nixpkgs.nixlore.dev>
In-Reply-To: <353062@nixpkgs.nixlore.dev>
References: <353062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353062/commits/dcaa6ad0911590df7bb65a2bb2259538bcb28d47
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spatial-image/multiscale-spatial-image/compare/refs/tags/v1.0.1...v2.0.0

Changelog: https://github.com/spatial-image/multiscale-spatial-image/releases/tag/v2.0.0
---
 .../python-modules/multiscale-spatial-image/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multiscale-spatial-image/default.nix b/pkgs/development/python-modules/multiscale-spatial-image/default.nix
index 90891e4f19ea..939e144c2c0e 100644
--- a/pkgs/development/python-modules/multiscale-spatial-image/default.nix
+++ b/pkgs/development/python-modules/multiscale-spatial-image/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "multiscale-spatial-image";
-  version = "1.0.1";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "spatial-image";
     repo = "multiscale-spatial-image";
     rev = "refs/tags/v${version}";
-    hash = "sha256-s/88N8IVkj+9MZYAtEJSpmmDdjIxf4S6U5gYr86Ikrw=";
+    hash = "sha256-SNAbkFgShb1FSM4tXoyf2L27LmpWznMThgAVfJwI00A=";
   };
 
   build-system = [ hatchling ];
