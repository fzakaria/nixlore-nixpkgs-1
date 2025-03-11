From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.qpsolvers: refactor
Date: Tue, 11 Mar 2025 23:02:16 +0000
Message-ID: <389112.patch.cef753b4b12a@nixpkgs.nixlore.dev>
In-Reply-To: <389112@nixpkgs.nixlore.dev>
References: <389112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389112/commits/cef753b4b12a978ac8e9419a60cd883594ec9276
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpsolvers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index 13f5492d1b6f..65a93580217a 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -32,11 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-6oqCUya0ObY51zPtJl8BFK7UeX5X2SUx6p3bGQSN/gQ=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
   pythonImportsCheck = [ "qpsolvers" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
   ];
