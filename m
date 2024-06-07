From: "vegamink" <mike@vegamink.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msieve: 1050 -> 1052
Date: Fri, 07 Jun 2024 23:02:08 +0000
Message-ID: <318125.patch.e71dd6a296ca@nixpkgs.nixlore.dev>
In-Reply-To: <318125@nixpkgs.nixlore.dev>
References: <318125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318125/commits/e71dd6a296cad2830769057b893c64122a41e6a9
X-GitHub-Login: vegamink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/msieve/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/msieve/default.nix b/pkgs/applications/science/math/msieve/default.nix
index 1de6d416a0e6..756fb6abd91c 100644
--- a/pkgs/applications/science/math/msieve/default.nix
+++ b/pkgs/applications/science/math/msieve/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "msieve";
-  version = "r1050";
+  version = "1052";
 
   src = fetchsvn {
     url = "svn://svn.code.sf.net/p/msieve/code/trunk";
-    rev = "1050";
-    hash = "sha256-cn6OhE4zhrpB7BFrRdOnucjATbfo5mLkK7O0Usx1quE=";
+    rev = version;
+    hash = "sha256-kQJOXbA6XZi1p3gS20fVlNiHoFpks6YceyLFL5I9paY=";
   };
 
   buildInputs = [ zlib gmp ecm ];
