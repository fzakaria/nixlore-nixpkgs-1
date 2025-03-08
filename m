From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyfunctional: 1.4.3 -> 1.5.0
Date: Sat, 08 Mar 2025 18:28:11 +0000
Message-ID: <388268.patch.437d49704ad4@nixpkgs.nixlore.dev>
In-Reply-To: <388268@nixpkgs.nixlore.dev>
References: <388268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388268/commits/437d49704ad4c882519259514eca9e8a49b0394b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfunctional/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyfunctional/default.nix b/pkgs/development/python-modules/pyfunctional/default.nix
index df00801b1d47..704870e9e14f 100644
--- a/pkgs/development/python-modules/pyfunctional/default.nix
+++ b/pkgs/development/python-modules/pyfunctional/default.nix
@@ -8,16 +8,16 @@
   tabulate,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "pyfunctional";
-  version = "1.4.3";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EntilZha";
     repo = "PyFunctional";
-    tag = "v${version}";
-    hash = "sha256-utUmHQw7Y5pQJkwuy8CbPnCrAd/esaf0n1Exr/trcRg=";
+    rev = "6ed2e9a8a73d97141a8a7edab25e1aefadc256a3"; # missing tag
+    hash = "sha256-u7gcZEeg1exb98aVUOorVhxUHqjX50aPTpE5gR6sONI=";
   };
 
   build-system = [ poetry-core ];
