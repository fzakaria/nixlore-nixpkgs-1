From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hoomd-blue: 2.3.4 -> 4.8.2
Date: Sun, 25 Aug 2024 01:29:59 +0000
Message-ID: <337140.patch.06939f0fa0b0@nixpkgs.nixlore.dev>
In-Reply-To: <337140@nixpkgs.nixlore.dev>
References: <337140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337140/commits/06939f0fa0b078dd2fa87e70b69d3f4f3d73e869
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hoomd-blue/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index c597a0acfc30..62d68a8d8149 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -20,16 +20,16 @@ let
   withMPI = (mpi != null);
 in
 buildPythonPackage rec {
-  version = "2.3.4";
+  version = "4.8.2";
   pname = "hoomd-blue";
   pyproject = false; # Built with cmake
 
   src = fetchFromGitHub {
     owner = "glotzerlab";
     repo = "hoomd-blue";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     fetchSubmodules = true;
-    hash = "sha256-VAUpiuBp+hw/kgfoFvgNY1nvtF4YC1uoHQOq3YJLxEY=";
+    hash = "sha256-TpShA3tP2gJ8y/A5Mx9QRoBGadiSdGnsZLVHcV3LvBQ=";
   };
 
   passthru = {
