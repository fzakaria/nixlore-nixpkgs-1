From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bqplot: 0.12.43 -> 0.12.45
Date: Fri, 23 May 2025 14:41:23 +0000
Message-ID: <410194.patch.337ac5f8de5e@nixpkgs.nixlore.dev>
In-Reply-To: <410194@nixpkgs.nixlore.dev>
References: <410194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410194/commits/337ac5f8de5ec1e0ce194045838afaa6e26dfcc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bqplot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index cd8495a818e6..03cf2b92c7cb 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "bqplot";
-  version = "0.12.43";
+  version = "0.12.45";
 
   format = "pyproject";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8rRp0fA99PUYc8sEBqJLVs30qDX8WqlWB3b8Y2uLNEk=";
+    hash = "sha256-7eAOn999kuQ8wtG5aRx9oXa2IW/dGHyOkvGde+rKXio=";
   };
 
   # upstream seems in flux for 0.13 release. they seem to want to migrate from
