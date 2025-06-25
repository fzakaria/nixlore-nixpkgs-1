From: "apokryff" <megagugl530@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] onlyoffice-desktopeditors: 8.3.1 -> 9.0.0
Date: Wed, 25 Jun 2025 16:26:46 +0000
Message-ID: <419953.patch.277f3262383e@nixpkgs.nixlore.dev>
In-Reply-To: <419953@nixpkgs.nixlore.dev>
References: <419953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419953/commits/277f3262383e944dda3ff468f9ebb747d422d59f
X-GitHub-Login: tuxperger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 218b1a7bcfb5..a73630f1061d 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -66,11 +66,11 @@ let
 
   derivation = stdenv.mkDerivation rec {
     pname = "onlyoffice-desktopeditors";
-    version = "8.3.1";
+    version = "9.0.0";
     minor = null;
     src = fetchurl {
       url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-      hash = "sha256-6eoXLOLshHpn3eaEx57ll66nD+gs1LZUET0CSm4od5c=";
+      hash = "sha256-mGjFFuuplGINgjuIEHoO3AO4ppkum1lifj5ukbfWWS8=";
     };
 
     nativeBuildInputs = [
