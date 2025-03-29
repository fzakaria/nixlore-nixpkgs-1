From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ecdsa: 0.19.0 -> 0.19.1
Date: Sat, 29 Mar 2025 11:35:46 +0000
Message-ID: <394287.patch.79728601521d@nixpkgs.nixlore.dev>
In-Reply-To: <394287@nixpkgs.nixlore.dev>
References: <394287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394287/commits/79728601521d250d59aa9d653ec078158dff276a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ecdsa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ecdsa/default.nix b/pkgs/development/python-modules/ecdsa/default.nix
index 85eee5a8a953..11fb0ac08cc4 100644
--- a/pkgs/development/python-modules/ecdsa/default.nix
+++ b/pkgs/development/python-modules/ecdsa/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "ecdsa";
-  version = "0.19.0";
+  version = "0.19.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YOqtEZllmQDdCvUh7UYreTu9+GdDKzlI6HQWrkyva/g=";
+    hash = "sha256-R4y6e2JVWGb8s7s/6YXgbey9to71VxPE5auYxX1QjmE=";
   };
 
   propagatedBuildInputs = [ six ];
