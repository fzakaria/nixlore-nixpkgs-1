From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.asyncpg: fix build
Date: Fri, 21 Mar 2025 21:22:47 +0000
Message-ID: <391950.patch.78dac4e3bd76@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950/commits/78dac4e3bd76d5dc947239150cd22bc62f189e10
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncpg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index afd0c609cb3f..9800efe325b9 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
     libpq.pg_config
     uvloop
     postgresql
+    postgresql.pg_config
     pytest-xdist
     pytestCheckHook
     distro
