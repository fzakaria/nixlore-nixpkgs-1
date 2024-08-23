From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] soapysdr: swig2 -> swig3
Date: Fri, 23 Aug 2024 19:21:28 +0000
Message-ID: <336845.patch.a0fb3d0aeb63@nixpkgs.nixlore.dev>
In-Reply-To: <336845@nixpkgs.nixlore.dev>
References: <336845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336845/commits/a0fb3d0aeb6376f3e688dff5bf495890f11dde19
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapysdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index ee03d67d5986..0754d77f7009 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -9,7 +9,7 @@
 , ncurses
 , usePython ? false
 , python ? null
-, swig2
+, swig3
 , extraPackages ? [ ]
 , buildPackages
 , testers
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ] ++ lib.optionals usePython [
     python
-    swig2
+    swig3
   ];
 
   propagatedBuildInputs = lib.optionals usePython [
