From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pex: use new style
Date: Fri, 10 Nov 2023 01:41:37 +0000
Message-ID: <266563.patch.639d7a3c841f@nixpkgs.nixlore.dev>
In-Reply-To: <266563@nixpkgs.nixlore.dev>
References: <266563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266563/commits/639d7a3c841f0d8bd0ac6f676cb70a7cea5a1acc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index 63cca8887e76..1d288d2f4389 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -8,7 +8,7 @@
 buildPythonPackage rec {
   pname = "pex";
   version = "2.1.151";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
