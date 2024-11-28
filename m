From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql_jdbc: 9.0.0 -> 9.1.0
Date: Thu, 28 Nov 2024 07:28:20 +0000
Message-ID: <359753.patch.5ff378b7b8a8@nixpkgs.nixlore.dev>
In-Reply-To: <359753@nixpkgs.nixlore.dev>
References: <359753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359753/commits/5ff378b7b8a84ea09446cb6a3d8be9fabd5b6926
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql_jdbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql_jdbc/package.nix b/pkgs/by-name/my/mysql_jdbc/package.nix
index 1a92e75b9322..15c9f519be71 100644
--- a/pkgs/by-name/my/mysql_jdbc/package.nix
+++ b/pkgs/by-name/my/mysql_jdbc/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mysql-connector-java";
-  version = "9.0.0";
+  version = "9.1.0";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/Connector-J/mysql-connector-j-${version}.zip";
-    hash = "sha256-3Czzu7hheuF0FYF8+GtjkxXSXfxTaqHrPa/+69I8Wfg=";
+    hash = "sha256-cs3VP+Rd99JrITkxqlVLn9x5FPyrppZcImhdE10VT0U=";
   };
 
   installPhase = ''
