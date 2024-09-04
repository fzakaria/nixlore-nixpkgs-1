From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-org-policy: 1.11.0 -> 1.11.1
Date: Wed, 04 Sep 2024 09:14:42 +0000
Message-ID: <339500.patch.558af4dda120@nixpkgs.nixlore.dev>
In-Reply-To: <339500@nixpkgs.nixlore.dev>
References: <339500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339500/commits/558af4dda1204d9165f2273171ad89c7ca02ba6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/python-org-policy/blob/v1.11.1/CHANGELOG.md
---
 .../python-modules/google-cloud-org-policy/default.nix   | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-org-policy/default.nix b/pkgs/development/python-modules/google-cloud-org-policy/default.nix
index ebc945eb848a..569583b66649 100644
--- a/pkgs/development/python-modules/google-cloud-org-policy/default.nix
+++ b/pkgs/development/python-modules/google-cloud-org-policy/default.nix
@@ -13,14 +13,15 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-org-policy";
-  version = "1.11.0";
-  format = "setuptools";
+  version = "1.11.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-3BJDTwbIDhscHDR8rcjLQP/JYZrktcW+tcK9WFyV2X8=";
+    pname = "google_cloud_org_policy";
+    inherit version;
+    hash = "sha256-E+H/y5UGlWselMwoHU4B9APkmEeQnTLxhMelowEJsa8=";
   };
 
   build-system = [ setuptools ];
