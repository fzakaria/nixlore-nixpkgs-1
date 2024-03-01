From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libappimage: add missing xz dependency
Date: Fri, 01 Mar 2024 12:41:32 +0000
Message-ID: <292568.patch.f0343f0b1506@nixpkgs.nixlore.dev>
In-Reply-To: <292568@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568/commits/f0343f0b1506cd2bb60df9cf789aaf77bbc47ca1
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libappimage/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
index 8d2a1013aff8..9e63c725c93b 100644
--- a/pkgs/by-name/li/libappimage/package.nix
+++ b/pkgs/by-name/li/libappimage/package.nix
@@ -16,6 +16,7 @@
   librsvg,
   squashfuse,
   xdg-utils-cxx,
+  xz, # for liblzma
   zlib,
 }:
 stdenv.mkDerivation rec {
@@ -66,6 +67,7 @@ stdenv.mkDerivation rec {
     libarchive
     squashfuse
     xdg-utils-cxx
+    xz
   ];
 
   propagatedBuildInputs = [
