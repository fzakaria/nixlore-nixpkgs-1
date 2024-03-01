From: "artyrian" <artyrian@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove space
Date: Fri, 01 Mar 2024 13:59:34 +0000
Message-ID: <292591.patch.b40f848cdda8@nixpkgs.nixlore.dev>
In-Reply-To: <292591@nixpkgs.nixlore.dev>
References: <292591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292591/commits/b40f848cdda83cecd108b4739e1b5782d0eecd79
X-GitHub-Login: artyrian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 5b3f1c914cbf..6b5f6fa00b41 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -130,7 +130,6 @@ buildPythonPackage rec {
   LIBPQ_DOCS_FILE = fetchurl {
     url = "https://raw.githubusercontent.com/postgres/postgres/496a1dc44bf1261053da9b3f7e430769754298b4/doc/src/sgml/libpq.sgml";
     hash = "sha256-JwtCngkoi9pb0pqIdNgukY8GbG5pUDZvrGAHZqjFOw4=";
-
   };
 
   inherit patches;
