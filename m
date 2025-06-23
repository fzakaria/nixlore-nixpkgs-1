From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework-databaselibrary: 2.0.4 -> 2.1.3
Date: Mon, 23 Jun 2025 22:52:26 +0000
Message-ID: <419404.patch.25a42e247c16@nixpkgs.nixlore.dev>
In-Reply-To: <419404@nixpkgs.nixlore.dev>
References: <419404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419404/commits/25a42e247c1648ea4ab22c4c244ee5ccaa2bdb80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotframework-databaselibrary/default.nix              | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
index efc09a7c95f3..15e766dd0a83 100644
--- a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
@@ -5,20 +5,19 @@
   setuptools,
   robotframework,
   robotframework-assertion-engine,
-  robotframework-excellib,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "robotframework-databaselibrary";
-  version = "2.0.4";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MarketSquare";
     repo = "Robotframework-Database-Library";
     tag = "v.${version}";
-    hash = "sha256-ixgKw5iZw81TlgvvbsJXI753OkHuyJHhSeNVqXtsY4w=";
+    hash = "sha256-XsRXQU31Q2iGUMJgDvIIcSsT8guALZO5tnIjwGLR8+Q=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +28,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     robotframework
     robotframework-assertion-engine
-    robotframework-excellib
   ];
 
   pythonImportsCheck = [ "DatabaseLibrary" ];
