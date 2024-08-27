From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] mapserver: swig -> swig4
Date: Tue, 27 Aug 2024 01:12:25 +0000
Message-ID: <337609.patch.dc848c155915@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/dc848c155915aefe7f0a0c4722eaa7bd25f3109c
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
index f91876752ded..e2fadeda3dca 100644
--- a/pkgs/by-name/ma/mapserver/package.nix
+++ b/pkgs/by-name/ma/mapserver/package.nix
@@ -24,7 +24,7 @@
   proj,
   protobufc,
   python3,
-  swig,
+  swig4,
   zlib,
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
       pkg-config
     ]
     ++ lib.optionals withPython [
-      swig
+      swig4
       python3.pkgs.setuptools
     ];
 
