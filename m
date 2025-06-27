From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.nvchecker: 2.16 -> 2.17
Date: Fri, 27 Jun 2025 06:07:12 +0000
Message-ID: <420439.patch.ca856d30e99d@nixpkgs.nixlore.dev>
In-Reply-To: <420439@nixpkgs.nixlore.dev>
References: <420439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420439/commits/ca856d30e99dfeaed283b36f333aabf94dca41eb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lilydjwg/nvchecker/compare/refs/tags/v2.16...refs/tags/v2.17

Changelog: https://github.com/lilydjwg/nvchecker/releases/tag/v2.17
(cherry picked from commit 9bc5a74efef4d294b7ea7c5caabe203c9881549b)
---
 pkgs/development/python-modules/nvchecker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index d93ae1ba406d..449873b36d06 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "nvchecker";
-  version = "2.16";
+  version = "2.17";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "lilydjwg";
     repo = "nvchecker";
     tag = "v${version}";
-    hash = "sha256-HdL3BnjQZzKXtjhQqDst6dJH82g3BONFsGUnwzDMRDA=";
+    hash = "sha256-jA41WoD0WXdb8CM9dUchIAhYd4GoUA9zLYbkaPIScLg=";
   };
 
   build-system = [ setuptools ];
