From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] qt5.qtModule: reformat arguments
Date: Thu, 02 Nov 2023 07:40:01 +0000
Message-ID: <264965.patch.760d596e3358@nixpkgs.nixlore.dev>
In-Reply-To: <264965@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965/commits/760d596e3358c74b60dbc4eae955fbacfbfa29ec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/qtModule.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 7d73e652b6ff..9e943a5f3aa0 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -1,4 +1,11 @@
-{ lib, mkDerivation, perl, qmake, patches, srcs }:
+{ lib
+, stdenv
+, mkDerivation
+, perl
+, qmake
+, patches
+, srcs
+}:
 
 let inherit (lib) licenses maintainers platforms; in
 
