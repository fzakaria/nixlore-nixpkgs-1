From: "Thomas Nixon" <tom@tomn.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] freecad: use opencamlib
Date: Wed, 19 Mar 2025 18:12:52 +0000
Message-ID: <391343.patch.9ae57299e170@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/9ae57299e170486b5f82e3559ea71213d89ef4e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows use of some experimental CAM features, which must be
explicitly enabled:

https://wiki.freecad.org/CAM_experimental
---
 pkgs/by-name/fr/freecad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 642c2fdf55a4..cd3e21f4533d 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -44,6 +44,7 @@ let
     gitpython
     ifcopenshell
     matplotlib
+    opencamlib
     pivy
     ply
     py-slvs
@@ -104,6 +105,7 @@ freecad-utils.makeCustomizable (
         medfile
         mpi
         ode
+        opencamlib
         pivy
         ply # for openSCAD file support
         py-slvs
