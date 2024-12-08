From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_networkmanager-vpnc:_1.2.8_=E2=86=92_1.4.0?=
Date: Sun, 08 Dec 2024 13:28:19 +0000
Message-ID: <363213.patch.0bfa2f14258f@nixpkgs.nixlore.dev>
In-Reply-To: <363213@nixpkgs.nixlore.dev>
References: <363213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363213/commits/0bfa2f14258f7f2e6d1e0b0fb3f115b5aa402624
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/compare/1.2.8...1.4.0
---
 pkgs/by-name/ne/networkmanager-vpnc/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-vpnc/package.nix b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
index a63039b2dea9..aa8899151753 100644
--- a/pkgs/by-name/ne/networkmanager-vpnc/package.nix
+++ b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
@@ -3,7 +3,6 @@
 , fetchurl
 , substituteAll
 , vpnc
-, intltool
 , pkg-config
 , networkmanager
 , libsecret
@@ -20,11 +19,11 @@
 
 stdenv.mkDerivation rec {
   pname = "NetworkManager-vpnc";
-  version = "1.2.8";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/NetworkManager-vpnc/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1l4xqlPI/cP95++EpNqpeaYFwj/THO/2R79+qqma+8w=";
+    sha256 = "47KpiIAnWht1FUvDF6eGQ8/fnqfnDfTu2WSPKeolNzA=";
   };
 
   patches = [
@@ -35,7 +34,6 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    intltool
     pkg-config
     file
   ];
