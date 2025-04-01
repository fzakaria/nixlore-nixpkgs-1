From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.polars:_1.21.0_=E2=86=92_1.26.0?=
Date: Tue, 01 Apr 2025 05:36:33 +0000
Message-ID: <395077.patch.17a34e7a419e@nixpkgs.nixlore.dev>
In-Reply-To: <395077@nixpkgs.nixlore.dev>
References: <395077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395077/commits/17a34e7a419ee902e2ff36c9a18a8a610b3da644
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pola-rs/polars/releases/tag/py-1.26.0
Diff: https://github.com/pola-rs/polars/compare/py-1.21.0...py-1.26.0
---
 pkgs/development/python-modules/polars/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 33db37bc9c3f..dcb74fc54d4c 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -40,7 +40,7 @@
 }:
 
 let
-  version = "1.21.0";
+  version = "1.26.0";
 
   # Hide symbols to prevent accidental use
   rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     owner = "pola-rs";
     repo = "polars";
     tag = "py-${version}";
-    hash = "sha256-/MmuaQG8ozl2yAVBXIibbtKjCQbw98azBFSKiP2PE0A=";
+    hash = "sha256-0klVNDAeJrAAl8jvaCoQ8oWNFHcSndkNNbp5ZDmY+xA=";
   };
 
   # Do not type-check assertions because some of them use unstable features (`is_none_or`)
@@ -67,7 +67,7 @@ buildPythonPackage rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-CVKT3x8SkpL7VFw6yc4pGwd0EYwufXtBp4Xl2eD88sM=";
+    hash = "sha256-eFcqUFpPAH0x1QoUDjTzf78/f2aliCUfHys1TQ81Ipo=";
   };
 
   requiredSystemFeatures = [ "big-parallel" ];
