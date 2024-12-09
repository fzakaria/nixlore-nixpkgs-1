From: "Riccardo Casatta" <riccardo@casatta.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 24.08.2 -> 24.11
Date: Mon, 09 Dec 2024 16:36:06 +0000
Message-ID: <363637.patch.227f91ba10d0@nixpkgs.nixlore.dev>
In-Reply-To: <363637@nixpkgs.nixlore.dev>
References: <363637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363637/commits/227f91ba10d0305058b158bf0d7d56be0797e41c
X-GitHub-Login: RCasatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 23157cd248d1..0b18bdc62224 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "clightning";
-  version = "24.08.2";
+  version = "24.11";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${version}/clightning-v${version}.zip";
-    hash = "sha256-U54HNOreulhvCYeULyBbl/WHQ7F9WQnSCSMGg5WUAdg=";
+    hash = "sha256-MWTzUn5kCBMr6u5k3qD7bVZjd7d+C+Z6I1noDcvXup4=";
   };
 
   # when building on darwin we need cctools to provide the correct libtool
