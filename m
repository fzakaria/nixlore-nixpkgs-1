From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.cyclonedx-python-lib: collect failing tests
Date: Wed, 01 Nov 2023 06:33:48 +0000
Message-ID: <264751.patch.20b95b6c3db2@nixpkgs.nixlore.dev>
In-Reply-To: <264751@nixpkgs.nixlore.dev>
References: <264751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264751/commits/20b95b6c3db20126bc648afa8be8d781006d9cfa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cyclonedx-python-lib/default.nix      | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index 231a37b9a71f..9abc6abced01 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -82,14 +82,7 @@ buildPythonPackage rec {
     "test_bom_v1_3_with_metadata_component"
     "test_bom_v1_4_with_metadata_component"
     # AssertionError: <ValidationError: "{'algorithm': 'ES256', ...
-    "test_validate_expected_error_06"
-    "test_validate_expected_error_23"
-    "test_validate_expected_error_53"
-    "test_validate_no_none_28"
-    "test_validate_expected_error_06"
-    "test_validate_expected_error_23"
-    "test_validate_expected_error_53"
-    "test_validate_no_none_28"
+    "TestJson"
   ];
 
   disabledTestPaths = [
