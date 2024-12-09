From: "Pasha Fistanto" <pasha@fstn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtool: 2.4.7 -> 2.5.4
Date: Mon, 09 Dec 2024 18:52:07 +0000
Message-ID: <363684.patch.f5be5f7371cc@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684/commits/f5be5f7371ccb80699e69d3ffeef4e05a25e3dc9
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/libtool/libtool2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index df07a2f6a5bf..fb9b3f26b7ee 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libtool";
-  version = "2.4.7";
+  version = "2.5.4";
 
   src = fetchurl {
     url = "mirror://gnu/libtool/${pname}-${version}.tar.gz";
-    sha256 = "sha256-BOlsJATqcMWQxUbrpCAqThJyLGQAFsErmy8c49SB6ag=";
+    sha256 = "sha256-2o67LOTc9GuQCY2vliz/po9LT2LqYPeY0O8Skp7eat8=";
   };
 
   outputs = [ "out" "lib" ];
