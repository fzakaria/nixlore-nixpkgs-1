From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.botocore-stubs: refactor
Date: Tue, 19 Mar 2024 06:03:13 +0000
Message-ID: <297105.patch.1f7580a11166@nixpkgs.nixlore.dev>
In-Reply-To: <297105@nixpkgs.nixlore.dev>
References: <297105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297105/commits/1f7580a1116676492fdc65199faf1dfef554912e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 99ac911fa615..0eb05bbae616 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -10,7 +10,7 @@
 buildPythonPackage rec {
   pname = "botocore-stubs";
   version = "1.34.65";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
