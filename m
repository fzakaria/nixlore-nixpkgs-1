From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxygen: 1.13.0 -> 1.13.2
Date: Mon, 13 Jan 2025 06:25:31 +0000
Message-ID: <373373.patch.2c2a56dba0ef@nixpkgs.nixlore.dev>
In-Reply-To: <373373@nixpkgs.nixlore.dev>
References: <373373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373373/commits/2c2a56dba0ef44460f2fffb4caf6659f8ea60ba6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://www.doxygen.nl/manual/changelog.html#log_1_13_1
- https://www.doxygen.nl/manual/changelog.html#log_1_13_2
---
 pkgs/development/tools/documentation/doxygen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index 66ccab402e2f..194b614a12d5 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "doxygen";
-  version = "1.13.0";
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "doxygen";
     repo = "doxygen";
     tag = "Release_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-XKzH2nMByE0WE7WX4YYj2boq9+iwD7SyO5w9/4g9cGE=";
+    hash = "sha256-tet2Ep2Mvucg2QBJbo9A6531cJhQ9L7+ZMmo07S8cwY=";
   };
 
   # https://github.com/doxygen/doxygen/issues/10928#issuecomment-2179320509
