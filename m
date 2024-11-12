From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.miasm: 0.1.5-unstable-2024-04-28 -> 0.1.5-unstable-2024-08-20
Date: Tue, 12 Nov 2024 07:49:23 +0000
Message-ID: <355370.patch.7d682551cc5d@nixpkgs.nixlore.dev>
In-Reply-To: <355370@nixpkgs.nixlore.dev>
References: <355370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355370/commits/7d682551cc5d93b73912ea0ed9daea41c048806a
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miasm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/miasm/default.nix b/pkgs/development/python-modules/miasm/default.nix
index ddbbd1262c53..beba82cc72a1 100644
--- a/pkgs/development/python-modules/miasm/default.nix
+++ b/pkgs/development/python-modules/miasm/default.nix
@@ -12,11 +12,11 @@
   setuptools,
 }:
 let
-  commit = "90dc1671b59077ee27c3d44d9d536d6659eb3bbe";
+  commit = "cbc722eed8dc807955bd46f84886ae74d161dd0c";
 in
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "miasm";
-  version = "0.1.5-unstable-2024-04-28";
+  version = "0.1.5-unstable-2024-08-20";
 
   pyproject = true;
   build-system = [ setuptools ];
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "cea-sec";
     repo = "miasm";
     rev = commit;
-    hash = "sha256-nkRcirJLmTwSL7lwd+Yk6mteU3YPnm5ekJ4eFF5FmYo=";
+    hash = "sha256-Ot11QuMtaJ8OQDAUgV3zVxTNp0kKc0Y9EXRZD96Caow=";
   };
 
   patches = [
