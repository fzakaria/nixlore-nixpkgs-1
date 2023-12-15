From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruamel-yaml: 0.17.32 -> 0.18.5
Date: Fri, 15 Dec 2023 14:26:05 +0000
Message-ID: <274473.patch.b944ebafe66f@nixpkgs.nixlore.dev>
In-Reply-To: <274473@nixpkgs.nixlore.dev>
References: <274473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274473/commits/b944ebafe66f288769b9b29e16242f04be33c707
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruamel-yaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
index 56df9d20c591..bc155e5e27e0 100644
--- a/pkgs/development/python-modules/ruamel-yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel-yaml/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "ruamel-yaml";
-  version = "0.17.32";
+  version = "0.18.5";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "ruamel.yaml";
     inherit version;
-    hash = "sha256-7JOQY3YZFOFFQpcqXLptM8I7CFmrY0L2HPBwz8YA78I=";
+    hash = "sha256-YZF+OjWlacETOo93LhImlhv1oRmL6n4j8GoIQd6hqw4=";
   };
 
   # Tests use relative paths
