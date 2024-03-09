From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d-spy: 1.8.0 -> 1.9.0
Date: Sat, 09 Mar 2024 06:39:31 +0000
Message-ID: <294441.patch.d9a0ad5ed6d9@nixpkgs.nixlore.dev>
In-Reply-To: <294441@nixpkgs.nixlore.dev>
References: <294441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294441/commits/d9a0ad5ed6d98541401c1620aaffdb8639631049
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/d-spy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/d-spy/default.nix b/pkgs/development/tools/misc/d-spy/default.nix
index 2d2ca20c0bc4..9f888522a16a 100644
--- a/pkgs/development/tools/misc/d-spy/default.nix
+++ b/pkgs/development/tools/misc/d-spy/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "d-spy";
-  version = "1.8.0";
+  version = "1.9.0";
 
   outputs = [ "out" "lib" "dev" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/d-spy/${lib.versions.majorMinor version}/d-spy-${version}.tar.xz";
-    sha256 = "+J15XQaG2C2h3OsjYUj3zlTVynjwuY4PEzayY6WvzqE=";
+    hash = "sha256-NytrpYzhwQFl3RR+vus5kQSP1tgCOe6ajbYn91yCjzY=";
   };
 
   nativeBuildInputs = [
@@ -54,6 +54,7 @@ stdenv.mkDerivation rec {
       lgpl3Plus # library
       gpl3Plus # app
     ];
+    mainProgram = "d-spy";
     maintainers = teams.gnome.members;
     platforms = platforms.linux;
   };
