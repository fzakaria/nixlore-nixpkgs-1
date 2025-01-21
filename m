From: "frederikstroem" <git@frederikstroem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 10.0.11 -> 11.1.2
Date: Tue, 21 Jan 2025 05:34:27 +0000
Message-ID: <375433.patch.efc395d5f7c3@nixpkgs.nixlore.dev>
In-Reply-To: <375433@nixpkgs.nixlore.dev>
References: <375433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375433/commits/efc395d5f7c3d0687ee5f9f628ef0b320a2e5ed6
X-GitHub-Login: frederikstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super-productivity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 4ce5ca9f7123..e96fa46fe336 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "super-productivity";
-  version = "10.0.11";
+  version = "11.1.2";
 
   src = fetchurl {
-    url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity-${version}.AppImage";
-    sha256 = "sha256-sYHfzqP/Vla0DEReVjaPvo8fe1wNdZnNDhefqPrPFPE=";
+    url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity-x86_64.AppImage";
+    sha256 = "sha256-AtN7x0Vt0wWxNoXwRc78drFE8UfMpssFBYZ83w1QgbU=";
     name = "${pname}-${version}.AppImage";
   };
 
