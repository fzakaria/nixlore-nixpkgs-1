From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmerfem: replace opencascade-occt_7_6 with opencascade-occt
Date: Wed, 18 Jun 2025 07:17:00 +0000
Message-ID: <417762.patch.0325b7e6da07@nixpkgs.nixlore.dev>
In-Reply-To: <417762@nixpkgs.nixlore.dev>
References: <417762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417762/commits/0325b7e6da07357d5ef84a50ac590afd9868d1d9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elmerfem/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
index 2c3f018cf645..8e91683a6d56 100644
--- a/pkgs/by-name/el/elmerfem/package.nix
+++ b/pkgs/by-name/el/elmerfem/package.nix
@@ -10,15 +10,12 @@
   pkg-config,
   libGL,
   libGLU,
-  opencascade-occt_7_6,
+  opencascade-occt,
   libsForQt5,
   tbb,
   vtkWithQt5,
   llvmPackages,
 }:
-let
-  opencascade-occt = opencascade-occt_7_6;
-in
 stdenv.mkDerivation rec {
   pname = "elmerfem";
   version = "9.0-unstable-2025-05-25";
