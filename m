From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sqlalchemy: normalize pname
Date: Mon, 11 Mar 2024 22:08:29 +0000
Message-ID: <295136.patch.70a131333749@nixpkgs.nixlore.dev>
In-Reply-To: <295136@nixpkgs.nixlore.dev>
References: <295136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295136/commits/70a1313337490ebe9150caf11c99d5b4552bd3be
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlalchemy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 0d3ac845f608..a98b5b7847ca 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -39,7 +39,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "SQLAlchemy";
+  pname = "sqlalchemy";
   version = "2.0.28";
   format = "pyproject";
 
