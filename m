From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] gnome.gnome-font-viewer: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:42:31 +0000
Message-ID: <336172.patch.f7396f98cb83@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/f7396f98cb83d4dd49891504f09382c43211691a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-font-viewer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-font-viewer/package.nix b/pkgs/by-name/gn/gnome-font-viewer/package.nix
index c97bad1879b8..c05243ecb529 100644
--- a/pkgs/by-name/gn/gnome-font-viewer/package.nix
+++ b/pkgs/by-name/gn/gnome-font-viewer/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   version = "46.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-font-viewer/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-font-viewer/${lib.versions.major version}/gnome-font-viewer-${version}.tar.xz";
     hash = "sha256-WS9AHkhdAswETUh7tcjgTJYdpoViFnaKWfH/mL0tU3w=";
   };
 
