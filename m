From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] nnpdf: swig -> swig4
Date: Tue, 27 Aug 2024 01:12:16 +0000
Message-ID: <337609.patch.38f700ec8708@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/38f700ec87083507a5a3091e9b6eb19b55d0b6c5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/nnpdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/physics/nnpdf/default.nix b/pkgs/applications/science/physics/nnpdf/default.nix
index c1de306e6bf0..c650aef5b98d 100644
--- a/pkgs/applications/science/physics/nnpdf/default.nix
+++ b/pkgs/applications/science/physics/nnpdf/default.nix
@@ -10,7 +10,7 @@
 , yaml-cpp
 , python3
 , sqlite
-, swig
+, swig4
 }:
 
 stdenv.mkDerivation rec {
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     python3
     python3.pkgs.numpy
     sqlite
-    swig
+    swig4
   ];
 
   cmakeFlags = [
