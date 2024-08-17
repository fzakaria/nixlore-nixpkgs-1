From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.jupyterhub: 4.1.5 -> 4.1.6
Date: Sat, 17 Aug 2024 13:45:32 +0000
Message-ID: <335374.patch.4cef42095e79@nixpkgs.nixlore.dev>
In-Reply-To: <335374@nixpkgs.nixlore.dev>
References: <335374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335374/commits/4cef42095e79a9bdb47371ec560b293eca1a483f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterhub/jupyterhub/blob/4.1.6/docs/source/reference/changelog.md

security fix https://nvd.nist.gov/vuln/detail/CVE-2024-41942
---
 pkgs/development/python-modules/jupyterhub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index 7a08e773646d..d8c8b570fa00 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -67,14 +67,14 @@ in
 
 buildPythonPackage rec {
   pname = "jupyterhub";
-  version = "4.1.5";
+  version = "4.1.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Y7ofxxhDbBUZRqWKO0A+xP6LP2JPsZW8HY5ww5sz4ZQ=";
+    hash = "sha256-nuQXgLz0tvrKXtzh0LDlzMPcDlcRqC+rXGNwBhYtotc=";
   };
 
   # Most of this only applies when building from source (e.g. js/css assets are
