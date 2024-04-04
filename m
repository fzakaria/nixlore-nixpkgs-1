From: "Maxine Aubrey" <max@ine.dev>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_041/100]_networkmanager:_1.44.2_=E2=86=92_1.44.4?=
Date: Thu, 04 Apr 2024 05:00:32 +0000
Message-ID: <301438.patch.d5dc9f10ded1@nixpkgs.nixlore.dev>
In-Reply-To: <301438@nixpkgs.nixlore.dev>
References: <301438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301438/commits/d5dc9f10ded1de5d6e71d2a49ecb1490b91fb89d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://download.gnome.org/sources/NetworkManager/1.44/NetworkManager-1.44.4.news
https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/compare/1.44.2...1.44.4
---
 pkgs/tools/networking/networkmanager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index 5490977df12d..7b6ebb56f723 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -57,11 +57,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "networkmanager";
-  version = "1.44.2";
+  version = "1.44.4";
 
   src = fetchurl {
     url = "mirror://gnome/sources/NetworkManager/${lib.versions.majorMinor version}/NetworkManager-${version}.tar.xz";
-    sha256 = "sha256-S1i/OsV+LO+1ZS79CUXrC0vDamPZKmGrRx2LssmkIOE=";
+    hash = "sha256-Aq+4X1qKPT1w0LahLIttst4uSWt3evW1cYLmC4CgNIk=";
   };
 
   outputs = [ "out" "dev" "devdoc" "man" "doc" ];
