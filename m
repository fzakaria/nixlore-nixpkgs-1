From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyprobables: refactor
Date: Mon, 23 Dec 2024 08:06:14 +0000
Message-ID: <367577.patch.1faac858bf53@nixpkgs.nixlore.dev>
In-Reply-To: <367577@nixpkgs.nixlore.dev>
References: <367577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367577/commits/1faac858bf53d66dbf5810634b5e96a47f195527
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprobables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyprobables/default.nix b/pkgs/development/python-modules/pyprobables/default.nix
index 6fe0fd4eb0c5..ae05c1c17fc7 100644
--- a/pkgs/development/python-modules/pyprobables/default.nix
+++ b/pkgs/development/python-modules/pyprobables/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     hash = "sha256-yJUYGfy+d+Xfk1DUDvBeWk0EcNPuW4DcUHx3G3jzEdc=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Probabilistic data structures";
     homepage = "https://github.com/barrust/pyprobables";
-    changelog = "https://github.com/barrust/pyprobables/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/barrust/pyprobables/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
