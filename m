From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyphen: 0.17.0 -> 0.17.2
Date: Fri, 24 Jan 2025 12:22:39 +0000
Message-ID: <376375.patch.2ee6dd35b83c@nixpkgs.nixlore.dev>
In-Reply-To: <376375@nixpkgs.nixlore.dev>
References: <376375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376375/commits/2ee6dd35b83c8ce8db087f8652eecb22f0dff57c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyphen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
index 4cc14534185b..bfb0f0d84038 100644
--- a/pkgs/development/python-modules/pyphen/default.nix
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyphen";
-  version = "0.17.0";
+  version = "0.17.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HROs0c43o4TXYSlUrmx4AbtMUxbaDiuTeyEnunAqPaQ=";
+    hash = "sha256-9gZHqcmzDsbFmRAJevgrxd0tNldrkY5EFI2LB+87SqM=";
   };
 
   build-system = [ flit-core ];
