From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gpgme: swig2 -> swig4
Date: Fri, 23 Aug 2024 19:21:31 +0000
Message-ID: <336845.patch.1a92b1205d31@nixpkgs.nixlore.dev>
In-Reply-To: <336845@nixpkgs.nixlore.dev>
References: <336845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336845/commits/1a92b1205d31863be2df0b4f70c70afdf3d4c952
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gpgme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index 395ccfde0632..d888a688e78d 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -14,7 +14,7 @@
 , buildPackages
 , qtbase ? null
 , pythonSupport ? false
-, swig2 ? null
+, swig4 ? null
 # only for passthru.tests
 , libsForQt5
 , qt6Packages
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     python3.pkgs.setuptools
     python3.pkgs.wheel
     ncurses
-    swig2
+    swig4
     which
   ];
 
