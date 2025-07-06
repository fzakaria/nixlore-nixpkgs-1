From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ciscoconfparse2: relax tomlkit
Date: Sun, 06 Jul 2025 07:45:41 +0000
Message-ID: <422873.patch.9cdcdf177e96@nixpkgs.nixlore.dev>
In-Reply-To: <422873@nixpkgs.nixlore.dev>
References: <422873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422873/commits/9cdcdf177e969ac0e8e1ea91b960223812214451
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ciscoconfparse2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ciscoconfparse2/default.nix b/pkgs/development/python-modules/ciscoconfparse2/default.nix
index 218ca589ae61..166eaba86ea4 100644
--- a/pkgs/development/python-modules/ciscoconfparse2/default.nix
+++ b/pkgs/development/python-modules/ciscoconfparse2/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
     "attrs"
     "hier-config"
     "passlib"
+    "tomlkit"
     "typeguard"
   ];
 
