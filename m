From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_top: 4.1.0 -> 4.1.1
Date: Fri, 06 Dec 2024 04:58:03 +0000
Message-ID: <362306.patch.51cba623611d@nixpkgs.nixlore.dev>
In-Reply-To: <362306@nixpkgs.nixlore.dev>
References: <362306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362306/commits/51cba623611daca7b02c2e7ef0e91159f7a5f2f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg_top/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pg_top/package.nix b/pkgs/by-name/pg/pg_top/package.nix
index 14327c00c602..d004475f736c 100644
--- a/pkgs/by-name/pg/pg_top/package.nix
+++ b/pkgs/by-name/pg/pg_top/package.nix
@@ -3,7 +3,6 @@
   fetchurl,
   lib,
   libbsd,
-  libelf,
   ncurses,
   postgresql,
   stdenv,
@@ -11,16 +10,15 @@
 
 stdenv.mkDerivation rec {
   pname = "pg_top";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchurl {
     url = "https://pg_top.gitlab.io/source/pg_top-${version}.tar.xz";
-    sha256 = "sha256-WdSiQURJgtBCYoS/maImppcyM8wzUIJzLWmiSZPlx1Q=";
+    sha256 = "sha256-85LObBS9aAt7Ck5yiK0g2CAKxiYtnWp5XnTAUB5ui/k=";
   };
 
   buildInputs = [
     libbsd
-    libelf
     ncurses
     postgresql
   ];
