From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] morgen: 3.6.6 -> 3.6.9
Date: Thu, 13 Mar 2025 18:33:21 +0000
Message-ID: <389592.patch.6ecd6c11e8b9@nixpkgs.nixlore.dev>
In-Reply-To: <389592@nixpkgs.nixlore.dev>
References: <389592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389592/commits/6ecd6c11e8b9a48df352004d6557329ba2b66988
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morgen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/morgen/package.nix b/pkgs/by-name/mo/morgen/package.nix
index 5c59d7a2ec64..c7c35cdae86b 100644
--- a/pkgs/by-name/mo/morgen/package.nix
+++ b/pkgs/by-name/mo/morgen/package.nix
@@ -3,12 +3,12 @@
 
 stdenv.mkDerivation rec {
   pname = "morgen";
-  version = "3.6.6";
+  version = "3.6.9";
 
   src = fetchurl {
     name = "morgen-${version}.deb";
     url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
-    hash = "sha256-QisOXMj6uUMluPruUjtOEK93l+aZe7qsJUAZ589RzvU=";
+    hash = "sha256-An3CfJQ89aqpxMOf20YG+cuEVDrhgMGAm/Scn4hMV8E=";
   };
 
   nativeBuildInputs = [
