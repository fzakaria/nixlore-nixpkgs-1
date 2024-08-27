From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] nnpdf: apply nixfmt
Date: Tue, 27 Aug 2024 01:12:17 +0000
Message-ID: <337609.patch.2a30e8cdba3e@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/2a30e8cdba3e763115cbd4a343d215e1bd413922
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/nnpdf/default.nix         | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/physics/nnpdf/default.nix b/pkgs/applications/science/physics/nnpdf/default.nix
index c650aef5b98d..ac2aa18bd8ed 100644
--- a/pkgs/applications/science/physics/nnpdf/default.nix
+++ b/pkgs/applications/science/physics/nnpdf/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, apfel
-, gsl
-, lhapdf
-, libarchive
-, yaml-cpp
-, python3
-, sqlite
-, swig4
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  apfel,
+  gsl,
+  lhapdf,
+  libarchive,
+  yaml-cpp,
+  python3,
+  sqlite,
+  swig4,
 }:
 
 stdenv.mkDerivation rec {
