From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-data-tables: 12.6.0 -> 12.7.0
Date: Tue, 13 May 2025 22:59:12 +0000
Message-ID: <406888.patch.b9511a862c3e@nixpkgs.nixlore.dev>
In-Reply-To: <406888@nixpkgs.nixlore.dev>
References: <406888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406888/commits/b9511a862c3e2648fbef3c7962788ea046ed3e63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-data-tables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-data-tables/default.nix b/pkgs/development/python-modules/azure-data-tables/default.nix
index dee9d7bbd047..7232032c283a 100644
--- a/pkgs/development/python-modules/azure-data-tables/default.nix
+++ b/pkgs/development/python-modules/azure-data-tables/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-data-tables";
-  version = "12.6.0";
+  version = "12.7.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_data_tables";
     inherit version;
-    hash = "sha256-4NVZgROFX5EU/XZxYj01UJ+Ddylwz9xZeQGzX0LcMTQ=";
+    hash = "sha256-sU/JSjIjooNf9WiOF9jhB7J8fNfEEUE48qyBNzcjcF0=";
   };
 
   build-system = [ setuptools ];
