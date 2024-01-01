From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Update default.nix
Date: Mon, 01 Jan 2024 04:06:02 +0000
Message-ID: <278003.patch.0b711980cdf5@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/0b711980cdf53ef48771960a884041d1d8615802
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqlite3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index 6942d6502824..f4819851190f 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
     rm -rf $out/${python.sitePackages}/tests
   '';
 
+  pythonImportsCheck = [ "pysqlite3" ];
+
   meta = with lib; {
     homepage = "https://github.com/coleifer/pysqlite3";
     description = "SQLite3 DB-API 2.0 driver from Python 3";
