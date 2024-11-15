From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl: 8.6.13 -> 8.6.15
Date: Fri, 15 Nov 2024 00:50:27 +0000
Message-ID: <356047.patch.c7e2230a5da4@nixpkgs.nixlore.dev>
In-Reply-To: <356047@nixpkgs.nixlore.dev>
References: <356047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356047/commits/c7e2230a5da44c1730f7e1f9f5307b064029b5b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8d86f5728a8a4fdc832a88e78eba4aab29ef992)
---
 pkgs/development/interpreters/tcl/8.6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/8.6.nix b/pkgs/development/interpreters/tcl/8.6.nix
index 0edd47e83d6c..9da653b2f761 100644
--- a/pkgs/development/interpreters/tcl/8.6.nix
+++ b/pkgs/development/interpreters/tcl/8.6.nix
@@ -2,12 +2,12 @@
 
 callPackage ./generic.nix (args // rec {
   release = "8.6";
-  version = "${release}.13";
+  version = "${release}.15";
 
   # Note: when updating, the hash in pkgs/development/libraries/tk/8.6.nix must also be updated!
 
   src = fetchurl {
     url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
-    sha256 = "sha256-Q6H650EvYf8R3iz9BdKM/Dpzdi81SkF8YjcKVOLK8GY=";
+    sha256 = "sha256-hh4Vl1Py4vvW7BSEEDcVsL5WvjNXUiuFjTy7X4k//vE=";
   };
 })
