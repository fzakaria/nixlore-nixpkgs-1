From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-ai-generativelanguage: 0.6.7 -> 0.6.9
Date: Fri, 23 Aug 2024 21:57:48 +0000
Message-ID: <336879.patch.f365aef9c72e@nixpkgs.nixlore.dev>
In-Reply-To: <336879@nixpkgs.nixlore.dev>
References: <336879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336879/commits/f365aef9c72efe33009578103c48695f686e4751
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-ai-generativelanguage-v0.6.9/packages/google-ai-generativelanguage/CHANGELOG.md
---
 .../google-ai-generativelanguage/default.nix               | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-ai-generativelanguage/default.nix b/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
index 662631c36fb2..2732b2eb4137 100644
--- a/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
+++ b/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
@@ -17,14 +17,15 @@
 
 buildPythonPackage rec {
   pname = "google-ai-generativelanguage";
-  version = "0.6.7";
+  version = "0.6.9";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6eLvojtiwxGPhkFu75zEgBkjDScVxVWsYfnh6oBQMTI=";
+    pname = "google_ai_generativelanguage";
+    inherit version;
+    hash = "sha256-iZ8dOgbvqXOfHNnSeIBwF42zPInUp28uj02nb2SRVfo=";
   };
 
   build-system = [ setuptools ];
