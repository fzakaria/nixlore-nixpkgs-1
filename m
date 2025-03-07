From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python313Packages.typer: 0.15.1 -> 0.15.2
Date: Fri, 07 Mar 2025 09:58:04 +0000
Message-ID: <387840.patch.8ea88560fe7e@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/8ea88560fe7e1671620b019afe7a2683683c9516
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tiangolo/typer/releases/tag/0.15.2
---
 pkgs/development/python-modules/typer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index f9384b1fee22..f97ce9b36a65 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "typer";
-  version = "0.15.1";
+  version = "0.15.2";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-oFiMCn+mihl4oGmBhld3j4ar5v9epqv0cvlAoIv+Two=";
+    hash = "sha256-qy+rR1M6gTxJ/h8WsaNw/VgZCZwAsRngYz32XyIUS6U=";
   };
 
   build-system = [ pdm-backend ];
