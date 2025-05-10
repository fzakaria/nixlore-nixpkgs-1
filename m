From: "Daniel Albert" <git@esclear.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgmodeler: 1.1.6 -> 1.2.0
Date: Sat, 10 May 2025 00:54:08 +0000
Message-ID: <405741.patch.e9b91497d6a6@nixpkgs.nixlore.dev>
In-Reply-To: <405741@nixpkgs.nixlore.dev>
References: <405741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405741/commits/e9b91497d6a6414a1091e74281ac75baec64aa36
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgmodeler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgmodeler/package.nix b/pkgs/by-name/pg/pgmodeler/package.nix
index 4bd18f89c949..177b06fee164 100644
--- a/pkgs/by-name/pg/pgmodeler/package.nix
+++ b/pkgs/by-name/pg/pgmodeler/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pgmodeler";
-  version = "1.1.6";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "pgmodeler";
     repo = "pgmodeler";
     rev = "v${version}";
-    sha256 = "sha256-ZoWCXCRaFQMf/RbcgXZQiF4+TDogdMOtccxOTk1c7Jw=";
+    sha256 = "sha256-q0XoShp+XERvyERLxi9uh//dNxVEtfL+UY9uVKqX4fI=";
   };
 
   nativeBuildInputs = [
