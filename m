From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.sorl-thumbnail: 12.9.0 -> 12.10.0
Date: Sun, 12 Nov 2023 06:14:56 +0000
Message-ID: <266978.patch.823b2d0bb325@nixpkgs.nixlore.dev>
In-Reply-To: <266978@nixpkgs.nixlore.dev>
References: <266978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266978/commits/823b2d0bb325eda3e2d7cd8d9aeffac56f04c07e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jazzband/sorl-thumbnail/blob/12.10.0/CHANGES.rst
---
 pkgs/development/python-modules/sorl-thumbnail/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sorl-thumbnail/default.nix b/pkgs/development/python-modules/sorl-thumbnail/default.nix
index 3fb4541d467c..2337d6b940c2 100644
--- a/pkgs/development/python-modules/sorl-thumbnail/default.nix
+++ b/pkgs/development/python-modules/sorl-thumbnail/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "sorl-thumbnail";
-  version = "12.9.0";
+  version = "12.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DLwvUhUufyJm48LLSuXYOv0ulv1eHELlZnNiuqo9LbM=";
+    hash = "sha256-3pWkkhf9/s7SIvo86qAdMS7i+KrVa6NNbHDy3umoSTg=";
   };
 
   nativeBuildInputs = [
