From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.flask-pymongo: 2.3.0 -> 3.0.1
Date: Tue, 01 Apr 2025 12:02:11 +0000
Message-ID: <395156.patch.28d2e879f8b6@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/28d2e879f8b67a27a6e61efd1c0cf9b802f193b9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/flask-pymongo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-pymongo/default.nix b/pkgs/development/python-modules/flask-pymongo/default.nix
index 6a6ae8f31d3b..ce53fefb77e4 100644
--- a/pkgs/development/python-modules/flask-pymongo/default.nix
+++ b/pkgs/development/python-modules/flask-pymongo/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "flask-pymongo";
-  version = "2.3.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "Flask-PyMongo";
     inherit version;
-    hash = "sha256-Yg6wLciAil/LkPJsq2y6nWv0l7FQMq48qZ34A2bjMxQ=";
+    hash = "sha256-0iW1HCHOyi5nDmzKebXFhK0XuWJStI6E47Qj3bczBMw=";
   };
 
   nativeBuildInputs = [
