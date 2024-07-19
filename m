From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mysql80: 8.0.38 -> 8.0.39
Date: Fri, 19 Jul 2024 23:15:40 +0000
Message-ID: <328542.patch.e72677116cdf@nixpkgs.nixlore.dev>
In-Reply-To: <328542@nixpkgs.nixlore.dev>
References: <328542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328542/commits/e72677116cdf7e2d74400fa76cb2d25d7724d9d0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-39.html
(cherry picked from commit ac184d1a52a6fb04b2a485447cc63131ac110f83)
---
 pkgs/servers/sql/mysql/8.0.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index 14099bfc26bc..b8522074d8c5 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql";
-  version = "8.0.38";
+  version = "8.0.39";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-0qXCL4tWLX4PEdm441yYeaUWYDlCTBNCclN9Ao1yGRQ=";
+    hash = "sha256-jEpLHUnHFJINJo/jmNeZVZqzxc9ZoDaGGUs3yz020ws=";
   };
 
   nativeBuildInputs = [ bison cmake pkg-config ]
