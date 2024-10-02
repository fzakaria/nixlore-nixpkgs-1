From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.std-uritemplate: 1.0.6 -> 2.0.0
Date: Wed, 02 Oct 2024 06:54:12 +0000
Message-ID: <345872.patch.ea7eafc3ca8f@nixpkgs.nixlore.dev>
In-Reply-To: <345872@nixpkgs.nixlore.dev>
References: <345872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345872/commits/ea7eafc3ca8fcbe76d63df6556d322e0e2cb3cbc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/std-uritemplate/std-uritemplate/releases/tag/2.0.0
---
 pkgs/development/python-modules/std-uritemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index b6c195ebf9d4..e9cd40e7c36c 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "std-uritemplate";
-  version = "1.0.6";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "std_uritemplate";
     inherit version;
-    hash = "sha256-m+1iEgSp27R/ieqVjJfEY9FfKLzLyAGquMmw11cZ7GI=";
+    hash = "sha256-vojIpKif7mdoI39ZTFN9k0fZbX5ouK0SIAo/EaD2OY8=";
   };
 
   build-system = [ poetry-core ];
