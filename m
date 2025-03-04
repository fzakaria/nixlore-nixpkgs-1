From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python313Packages.prettytable: 3.12.0 -> 3.15.1
Date: Tue, 04 Mar 2025 01:46:36 +0000
Message-ID: <386892.patch.0a4b8d07a331@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/0a4b8d07a33175f9964f86bf351b0feb965ae8c2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jazzband/prettytable/releases/tag/3.15.1
---
 pkgs/development/python-modules/prettytable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
index 32257b5ffa9a..69e14b308ef5 100644
--- a/pkgs/development/python-modules/prettytable/default.nix
+++ b/pkgs/development/python-modules/prettytable/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "prettytable";
-  version = "3.12.0";
+  version = "3.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "prettytable";
     tag = version;
-    hash = "sha256-RoBPmnuAOtTET898Gdm1zzPIst26GdCY5nU1PyJ+Nro=";
+    hash = "sha256-18FXxC1j5EWGnKzgNOr0TRRnlRXzQ9IwSe7YGx92Gf4=";
   };
 
   build-system = [
