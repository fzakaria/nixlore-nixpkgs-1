From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_29/30]_networkmanager-vpnc:_1.2.8_=E2=86=92_1.4.0?=
Date: Sun, 15 Dec 2024 13:52:17 +0000
Message-ID: <365374.patch.64268ff01835@nixpkgs.nixlore.dev>
In-Reply-To: <365374@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374/commits/64268ff01835c6ee4dca747a4660b8be20fdc934
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/compare/1.2.8...1.4.0
(cherry picked from commit e812c28e811b53479f60ec4f4a4a0450dfb5a5ac)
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
