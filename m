From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql_jdbc: 9.1.0 -> 9.2.0
Date: Sun, 26 Jan 2025 23:46:48 +0000
Message-ID: <377163.patch.c74b9a33050c@nixpkgs.nixlore.dev>
In-Reply-To: <377163@nixpkgs.nixlore.dev>
References: <377163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377163/commits/c74b9a33050c12a1417ed1152b5a142961c9280c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql_jdbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql_jdbc/package.nix b/pkgs/by-name/my/mysql_jdbc/package.nix
index bcafbc7b52f5..60132e1cc384 100644
--- a/pkgs/by-name/my/mysql_jdbc/package.nix
+++ b/pkgs/by-name/my/mysql_jdbc/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mysql-connector-java";
-  version = "9.1.0";
+  version = "9.2.0";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/Connector-J/mysql-connector-j-${version}.zip";
-    hash = "sha256-cs3VP+Rd99JrITkxqlVLn9x5FPyrppZcImhdE10VT0U=";
+    hash = "sha256-4+5QyBvRVSCYbc6a0vYuk9S/dgLkGwb22yttJHx/pkk=";
   };
 
   installPhase = ''
