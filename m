From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyarrow: check orc import
Date: Fri, 09 May 2025 11:15:18 +0000
Message-ID: <405543.patch.493cbcc71471@nixpkgs.nixlore.dev>
In-Reply-To: <405543@nixpkgs.nixlore.dev>
References: <405543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405543/commits/493cbcc714712f050bb97ab0eeb6fe346e4400e6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 9b0cf844422a..15b489bd7b73 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -164,6 +164,7 @@ buildPythonPackage rec {
       "flight"
       "fs"
       "json"
+      "orc"
       "parquet"
     ];
 
