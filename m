From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] squirrel-sql: drop khumba from maintainers
Date: Tue, 17 Dec 2024 06:44:11 +0000
Message-ID: <365789.patch.0258251acb28@nixpkgs.nixlore.dev>
In-Reply-To: <365789@nixpkgs.nixlore.dev>
References: <365789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365789/commits/0258251acb282180a05e64de9f2bba639cc9ebef
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/squirrel-sql/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
index 24719eb8b08c..e574f0575dd2 100644
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ b/pkgs/development/tools/database/squirrel-sql/default.nix
@@ -83,6 +83,5 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ khumba ];
   };
 }
