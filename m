From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.cloudflare: 2.14.2 -> 2.17.0
Date: Sat, 27 Jan 2024 16:40:40 +0000
Message-ID: <284295.patch.2a59d280f7de@nixpkgs.nixlore.dev>
In-Reply-To: <284295@nixpkgs.nixlore.dev>
References: <284295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284295/commits/2a59d280f7de350829066eff8fbea017dfff8ad0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudflare/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index d6f9eedbec0f..aa65ec7bdaaa 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , attrs
-, beautifulsoup4
 , requests
 , future
 , pyyaml
@@ -12,19 +11,18 @@
 
 buildPythonPackage rec {
   pname = "cloudflare";
-  version = "2.14.2";
+  version = "2.17.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HeSaiJKI2C3FwPKip0ZVKWe5nZYGP13zpXpwNkLiQLQ=";
+    hash = "sha256-B2jTIYRKrMu+PXf3zifxW5NW3/rIHqlPrgErObuO6D4=";
   };
 
   propagatedBuildInputs = [
     attrs
-    beautifulsoup4
     requests
     future
     pyyaml
