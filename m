From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pybugz: 0.13 -> 0.14
Date: Mon, 30 Dec 2024 16:15:58 +0000
Message-ID: <369439.patch.7d9d7d3a3c06@nixpkgs.nixlore.dev>
In-Reply-To: <369439@nixpkgs.nixlore.dev>
References: <369439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369439/commits/7d9d7d3a3c063faa824d814c486688f7da59aa9b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/williamh/pybugz/compare/0.13...0.14
---
 pkgs/by-name/py/pybugz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pybugz/package.nix b/pkgs/by-name/py/pybugz/package.nix
index e7d4170797a8..d4f35743f7a8 100644
--- a/pkgs/by-name/py/pybugz/package.nix
+++ b/pkgs/by-name/py/pybugz/package.nix
@@ -6,17 +6,17 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pybugz";
-  version = "0.13";
+  version = "0.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "williamh";
     repo = "pybugz";
     tag = version;
-    hash = "sha256-n7fUs8/O+Kjzk40ZhZzpEitbod0bZpYFug0dkA8+gNs=";
+    hash = "sha256-rhiCQPSh987QEM4aMd3R/7e6l+pm2eJDE7f5LckIuho=";
   };
 
-  build-system = [ python3Packages.setuptools ];
+  build-system = [ python3Packages.flit-core ];
 
   pythonImportsCheck = [ "bugz" ];
 
