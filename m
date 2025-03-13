From: "dagadtwok" <41807270+dagadtwok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pyroveil: fixed formatting
Date: Thu, 13 Mar 2025 20:55:11 +0000
Message-ID: <389645.patch.cb406987bc20@nixpkgs.nixlore.dev>
In-Reply-To: <389645@nixpkgs.nixlore.dev>
References: <389645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389645/commits/cb406987bc20cecfde937a5fe088e6cfb33977bd
X-GitHub-Login: dagadtwok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/pyroveil/default.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/games/pyroveil/default.nix b/pkgs/tools/games/pyroveil/default.nix
index ffa1b8ad9322..f6288b4fa3b0 100644
--- a/pkgs/tools/games/pyroveil/default.nix
+++ b/pkgs/tools/games/pyroveil/default.nix
@@ -1,13 +1,4 @@
-{
-    stdenv,
-    cmake,
-    lib,
-    ninja,
-    gcc,
-    git,
-    python311,
-    fetchFromGitHub
-}:
+{ stdenv, cmake, lib, ninja, gcc, git, python311, fetchFromGitHub }:
 
 stdenv.mkDerivation {
   pname = "Pyroveil";
@@ -27,13 +18,7 @@ stdenv.mkDerivation {
     };
   });
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-    gcc
-    git
-    python311
-  ];
+  nativeBuildInputs = [ cmake ninja gcc git python311 ];
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
 
   postPatch = ''
