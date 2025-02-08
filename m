From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.types-beautifulsoup4: 4.12.0.20241020 -> 4.12.0.20250204
Date: Sat, 08 Feb 2025 12:01:00 +0000
Message-ID: <380329.patch.a84634546e02@nixpkgs.nixlore.dev>
In-Reply-To: <380329@nixpkgs.nixlore.dev>
References: <380329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380329/commits/a84634546e02b0949ad10fd1467157b85690f216
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-beautifulsoup4/default.nix      | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/types-beautifulsoup4/default.nix b/pkgs/development/python-modules/types-beautifulsoup4/default.nix
index 17cc87e26b01..bc14576f7a57 100644
--- a/pkgs/development/python-modules/types-beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/types-beautifulsoup4/default.nix
@@ -8,12 +8,13 @@
 
 buildPythonPackage rec {
   pname = "types-beautifulsoup4";
-  version = "4.12.0.20241020";
+  version = "4.12.0.20250204";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-FYNw0I0M1Ei9EbEypQ/1J5I3pdS1g3vroHTeFSpRMFk=";
+    pname = "types_beautifulsoup4";
+    inherit version;
+    hash = "sha256-8IPY7cvQEnn4w5lbVs//LQHxu4lMO1AroRjTb7vElb8=";
   };
 
   build-system = [ setuptools ];
@@ -28,7 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Typing stubs for beautifulsoup4";
     homepage = "https://pypi.org/project/types-beautifulsoup4/";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
 }
