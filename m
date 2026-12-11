From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: 2.9.7 -> 2.9.8
Date: Fri, 11 Dec 2026 18:04:58 +0000
Message-ID: <600937.patch.7099096d2b46@nixpkgs.nixlore.dev>
In-Reply-To: <600937@nixpkgs.nixlore.dev>
References: <600937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600937/commits/7099096d2b469870a72ac8dc88093435d3cad9e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211180458.36m3rzpyPh_43qldWBv7FvDq_GJLo0PjD0c-yZ4XVx8@z>

---
 pkgs/by-name/pr/prusa-slicer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index d7b8c1016ef2..cdd17dd8a54e 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -63,14 +63,14 @@ let
 in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "prusa-slicer";
-  version = "2.9.7";
+  version = "2.9.8";
   # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
   # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
   # with --cores 32 on clang).
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "PrusaSlicer";
-    hash = "sha256-0NR3ob43ZFGBb8xGTNCX+X6sqeWSqcWrMYSD97K5Ps4=";
+    hash = "sha256-L0Kt8x9Z4E3Hex46quRTcAZiGnPsbcc1DY7LXa5ANzQ=";
     rev = "version_${finalAttrs.version}";
   };
 
