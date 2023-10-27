From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilv: 0.24.12 -> 0.24.14
Date: Fri, 27 Oct 2023 22:35:45 +0000
Message-ID: <263861.patch.bec6838dd1ee@nixpkgs.nixlore.dev>
In-Reply-To: <263861@nixpkgs.nixlore.dev>
References: <263861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263861/commits/bec6838dd1ee734bfa823dde20bd23296129e93c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://drobilla.net/2022/05/27/lilv-0-24-14.html
---
 pkgs/development/libraries/audio/lilv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/audio/lilv/default.nix b/pkgs/development/libraries/audio/lilv/default.nix
index 14b0d4c5e46f..71345e308295 100644
--- a/pkgs/development/libraries/audio/lilv/default.nix
+++ b/pkgs/development/libraries/audio/lilv/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lilv";
-  version = "0.24.12";
+  version = "0.24.14";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "https://download.drobilla.net/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-JqN3kIkMnB+DggO0f1sjIDNP6SwCpNJuu+Jmnb12kGE=";
+    hash = "sha256-Y5nfy+rWGhQ6zvOjitB4BHqyJbAEcK1dM3RWNzQdZAY=";
   };
 
   patches = [ ./lilv-pkgconfig.patch ];
