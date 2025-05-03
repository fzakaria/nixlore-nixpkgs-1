From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: remove unused pcre dependency
Date: Sat, 03 May 2025 14:58:04 +0000
Message-ID: <403933.patch.d83f0da9277b@nixpkgs.nixlore.dev>
In-Reply-To: <403933@nixpkgs.nixlore.dev>
References: <403933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403933/commits/d83f0da9277bd56ae45059001393554bd1917aba
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no mention of pcre in the upstream repo, nor does it appear anywhere when building while removed. It is unused
---
 pkgs/applications/misc/prusa-slicer/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index da47982cf58b..50dad04f82f1 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -28,7 +28,6 @@
   nlopt,
   opencascade-occt_7_6_1,
   openvdb,
-  pcre,
   qhull,
   tbb_2021_11,
   wxGTK32,
@@ -130,7 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
       nlopt
       opencascade-override'
       openvdb_tbb_2021_8
-      pcre
       qhull
       tbb_2021_11
       wxGTK-override'
