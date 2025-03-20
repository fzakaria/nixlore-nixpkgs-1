From: "Joel Holdsworth" <joel@airwebreathe.org.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_msitools:_0.103_=E2=86=92_0.106?=
Date: Thu, 20 Mar 2025 17:50:53 +0000
Message-ID: <391618.patch.3f48f5d986df@nixpkgs.nixlore.dev>
In-Reply-To: <391618@nixpkgs.nixlore.dev>
References: <391618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391618/commits/3f48f5d986dfa6a332542d19cd12ff48bd618f9e
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/msitools/-/compare/v0.103...v0.106

Signed-off-by: Joel Holdsworth <joel@airwebreathe.org.uk>
---
 pkgs/by-name/ms/msitools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/msitools/package.nix b/pkgs/by-name/ms/msitools/package.nix
index 232e071fe4dd..f210adf14ff4 100644
--- a/pkgs/by-name/ms/msitools/package.nix
+++ b/pkgs/by-name/ms/msitools/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation rec {
   pname = "msitools";
-  version = "0.103";
+  version = "0.106";
 
   src = fetchurl {
     url = "mirror://gnome/sources/msitools/${lib.versions.majorMinor version}/msitools-${version}.tar.xz";
-    hash = "sha256-0XYi7rvzf6TAm1m+C8jbCLJr4wCmcxx02h684mK86Dk=";
+    hash = "sha256-HtNCec+AgPFPG48Q5klHQSVJKgiZEufKcOWd+i5aZZs=";
   };
 
   nativeBuildInputs = [
