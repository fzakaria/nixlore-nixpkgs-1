From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pandas-stubs: 2.2.2.240909 -> 2.2.3.241126
Date: Sat, 04 Jan 2025 22:54:11 +0000
Message-ID: <371000.patch.bc511ed5feff@nixpkgs.nixlore.dev>
In-Reply-To: <371000@nixpkgs.nixlore.dev>
References: <371000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371000/commits/bc511ed5feffc3c42e5c52484753aca438e25183
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pandas-dev/pandas-stubs/compare/refs/tags/v2.2.2.240909...v2.2.3.241126
---
 pkgs/development/python-modules/pandas-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index 2b66e0c64039..c943f18a6e8b 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "pandas-stubs";
-  version = "2.2.2.240909";
+  version = "2.2.3.241126";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "pandas-dev";
     repo = "pandas-stubs";
     tag = "v${version}";
-    hash = "sha256-Dt2a4l5WAOizUeaDa80CRuvyPT9mWfFz+zGZMm3vQP4=";
+    hash = "sha256-y+td1x33mALh/AfDh0uIq7ebCBWWWCJewhvBQ4WNe3U=";
   };
 
   build-system = [ poetry-core ];
