From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jupyter-server: 2.10.1 -> 2.11.1
Date: Thu, 14 Dec 2023 12:05:34 +0000
Message-ID: <274207.patch.4610b83a4830@nixpkgs.nixlore.dev>
In-Reply-To: <274207@nixpkgs.nixlore.dev>
References: <274207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274207/commits/4610b83a4830872dfc1bfc547a61693ca178d21c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jupyter-server/jupyter_server/blob/v2.11.1/CHANGELOG.md
(cherry picked from commit 775de9fe27c258188b38e747061890ec88c15e05)
---
 pkgs/development/python-modules/jupyter-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index 5a61b06c5026..56792d7a3cc6 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "jupyter-server";
-  version = "2.10.1";
+  version = "2.11.1";
   format = "pyproject";
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "jupyter_server";
     inherit version;
-    hash = "sha256-5tomV6lUp4ee7SjMCOCBewH/2B1+q4Y0ZgOXtV+SZHI=";
+    hash = "sha256-/oC6uWSTrPX31s2aFXWvj70lPcJZGqTQFRMaHgO1eZo=";
   };
 
   nativeBuildInputs = [
