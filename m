From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: 3.6 -> 4.0
Date: Thu, 17 Oct 2024 10:24:17 +0000
Message-ID: <349251.patch.ad6c60524cec@nixpkgs.nixlore.dev>
In-Reply-To: <349251@nixpkgs.nixlore.dev>
References: <349251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349251/commits/ad6c60524cec2595c763f4c3fcbe196db1dbb477
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index a436a59aead7..d2dda2293bb8 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -30,7 +30,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "x265";
-  version = "3.6";
+  version = "4.0";
 
   outputs = [ "out" "dev" ];
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   # whether we fetch a source tarball or a tag from the git repo
   src = fetchurl {
     url = "https://bitbucket.org/multicoreware/x265_git/downloads/x265_${version}.tar.gz";
-    hash = "sha256-ZjUx80HFOJ9GDXMOYuEKT8yjQoyiyhCWk4Z7xf4uKAc=";
+    hash = "sha256-dbTQVinjZZE94xALOKRZsE4qIXqPMO+qkbVy2ObXEoI=";
   };
 
   patches = [
