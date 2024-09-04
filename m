From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-container: 2.49.0 -> 2.50.0
Date: Wed, 04 Sep 2024 08:21:17 +0000
Message-ID: <339476.patch.f5c984f7f746@nixpkgs.nixlore.dev>
In-Reply-To: <339476@nixpkgs.nixlore.dev>
References: <339476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339476/commits/f5c984f7f746f7dc45f8f7fbb7c0c8722445eff9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-container-v2.50.0/packages/google-cloud-container/CHANGELOG.md
---
 .../python-modules/google-cloud-container/default.nix      | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-container/default.nix b/pkgs/development/python-modules/google-cloud-container/default.nix
index 16794b8df65b..ce11293d2d8e 100644
--- a/pkgs/development/python-modules/google-cloud-container/default.nix
+++ b/pkgs/development/python-modules/google-cloud-container/default.nix
@@ -15,14 +15,15 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-container";
-  version = "2.49.0";
+  version = "2.50.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HBZFJ5oUVS1PIS/WBm4Xt/D0S+OGuM7gV43mInN8Lv8=";
+    pname = "google_cloud_container";
+    inherit version;
+    hash = "sha256-xq8m4jM6RcVAJVGdP0cZhriZQmT73AEJDLlXo9rjaQg=";
   };
 
   build-system = [ setuptools ];
