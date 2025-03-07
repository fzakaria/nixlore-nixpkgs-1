From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytedee-async: fix pythonImportsCheck
Date: Fri, 07 Mar 2025 20:11:14 +0000
Message-ID: <388014.patch.90367a5ac318@nixpkgs.nixlore.dev>
In-Reply-To: <388014@nixpkgs.nixlore.dev>
References: <388014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388014/commits/90367a5ac318e0aa8dd619fe5b54d5b7d6ff349a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytedee-async/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytedee-async/default.nix b/pkgs/development/python-modules/pytedee-async/default.nix
index 554adb539acf..a2c584cf98ac 100644
--- a/pkgs/development/python-modules/pytedee-async/default.nix
+++ b/pkgs/development/python-modules/pytedee-async/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   dependencies = [ aiohttp ];
 
-  pythonImportsCheck = [ "pytedee_async" ];
+  pythonImportsCheck = [ "aiotedee" ];
 
   # Module has no tests
   doCheck = false;
