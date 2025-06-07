From: "goatastronaut0212" <goatastronaut0212@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.16.5 -> 4.17.6
Date: Sat, 07 Jun 2025 12:37:55 +0000
Message-ID: <414736.patch.cc8a3137be01@nixpkgs.nixlore.dev>
In-Reply-To: <414736@nixpkgs.nixlore.dev>
References: <414736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414736/commits/cc8a3137be01639bc80a59acf6410e97edc303a5
X-GitHub-Login: goatastronaut0212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 2ff29641356a..1fc8aeedb372 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -11,7 +11,7 @@
   libXxf86vm,
 }:
 let
-  version = "4.16.5";
+  version = "4.17.6";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -34,7 +34,6 @@ let
       libXxf86vm
     ]
   );
-
 in
 stdenv.mkDerivation rec {
   pname = "unciv";
@@ -42,7 +41,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-CMyZlQ5zXHxUExH7aMIJ4nreEPz8Y0eeJ5nnt267SqU=";
+    hash = "sha256-J3OewOILoZD18y5xSjbhhlBBJz6zX3h1gtH4KYO6+Rk=";
   };
 
   dontUnpack = true;
