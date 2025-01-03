From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala_2_13: 2.13.12 -> 2.13.15
Date: Fri, 03 Jan 2025 17:27:11 +0000
Message-ID: <370675.patch.56d83477b10d@nixpkgs.nixlore.dev>
In-Reply-To: <370675@nixpkgs.nixlore.dev>
References: <370675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370675/commits/56d83477b10dcf77473e52bf9c686782db86f24d
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/2.x.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/scala/2.x.nix b/pkgs/development/compilers/scala/2.x.nix
index 0ed9ccb5cc01..793535c27d39 100644
--- a/pkgs/development/compilers/scala/2.x.nix
+++ b/pkgs/development/compilers/scala/2.x.nix
@@ -21,25 +21,25 @@ let
   versionMap = {
     "2.10" = {
       version = "2.10.7";
-      sha256 = "koMRmRb2u3cU4HaihAzPItWIGbNVIo7RWRrm92kp8RE=";
+      hash = "sha256-koMRmRb2u3cU4HaihAzPItWIGbNVIo7RWRrm92kp8RE=";
       pname = "scala_2_10";
     };
 
     "2.11" = {
       version = "2.11.12";
-      sha256 = "sR19M2mcpPYLw7K2hY/ZU+PeK4UiyUP0zaS2dDFhlqg=";
+      hash = "sha256-sR19M2mcpPYLw7K2hY/ZU+PeK4UiyUP0zaS2dDFhlqg=";
       pname = "scala_2_11";
     };
 
     "2.12" = {
       version = "2.12.18";
-      sha256 = "naIJCET+YPrbXln39F9aU3DBdnjcn7PYMmhDxETOA5g=";
+      hash = "sha256-naIJCET+YPrbXln39F9aU3DBdnjcn7PYMmhDxETOA5g=";
       pname = "scala_2_12";
     };
 
     "2.13" = {
-      version = "2.13.12";
-      sha256 = "r+fm+1njyIRX6Z9wGHMOUvuifI0V49cVT3KWggbKhxk=";
+      version = "2.13.15";
+      hash = "sha256-jXIZ0q2IHIHPdwmp5JU05s4S0Bft4Uc+r9Hpuyh8ObE=";
       pname = "scala_2_13";
     };
   };
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   name = "scala-${version}";
 
   src = fetchurl {
-    inherit sha256;
+    inherit hash;
     url = "https://www.scala-lang.org/files/archive/scala-${version}.tgz";
   };
 
