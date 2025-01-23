From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ohme: 1.2.3 -> 1.2.5
Date: Thu, 23 Jan 2025 12:21:02 +0000
Message-ID: <376092.patch.76769596e4c3@nixpkgs.nixlore.dev>
In-Reply-To: <376092@nixpkgs.nixlore.dev>
References: <376092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376092/commits/76769596e4c30a5db7fee449e305394e73da0d68
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dan-r/ohmepy/compare/refs/tags/v1.2.3...v1.2.5

Changelog: https://github.com/dan-r/ohmepy/releases/tag/v1.2.5
---
 pkgs/development/python-modules/ohme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ohme/default.nix b/pkgs/development/python-modules/ohme/default.nix
index c612dae29933..8a2454b3c019 100644
--- a/pkgs/development/python-modules/ohme/default.nix
+++ b/pkgs/development/python-modules/ohme/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "ohme";
-  version = "1.2.3";
+  version = "1.2.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "dan-r";
     repo = "ohmepy";
     tag = "v${version}";
-    hash = "sha256-hCwaB6YXtNHCNOyjRxDSonBdTpKqX9GmLwFMvrY9UpI=";
+    hash = "sha256-5BpztK8HXawEcafZ8ORdnDyz3s/K37B8hDb0dG6EitM=";
   };
 
   build-system = [ setuptools ];
