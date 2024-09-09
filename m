From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyaussiebb: 0.1.1 -> 0.1.4
Date: Mon, 09 Sep 2024 08:26:05 +0000
Message-ID: <340714.patch.61a5ce446748@nixpkgs.nixlore.dev>
In-Reply-To: <340714@nixpkgs.nixlore.dev>
References: <340714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340714/commits/61a5ce446748652db5f9c1ab10dd8c727bd71f10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yaleman/aussiebb/compare/refs/tags/v0.1.1...v0.1.4

Changelog: https://github.com/yaleman/pyaussiebb/blob/v0.1.4/CHANGELOG.md
---
 pkgs/development/python-modules/pyaussiebb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaussiebb/default.nix b/pkgs/development/python-modules/pyaussiebb/default.nix
index f33fe89fc2ea..3e34df90d30c 100644
--- a/pkgs/development/python-modules/pyaussiebb/default.nix
+++ b/pkgs/development/python-modules/pyaussiebb/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pyaussiebb";
-  version = "0.1.1";
+  version = "0.1.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "yaleman";
     repo = "aussiebb";
     rev = "refs/tags/v${version}";
-    hash = "sha256-XNf9vYMlTLqhYIVNw9GjPcXpOm5EYCcC4aGukR8g3zc=";
+    hash = "sha256-IW2HraJbgvf0G1eRXNpnsPMWlLXi2P9DTyk+tG5Hc2U=";
   };
 
   nativeBuildInputs = [ poetry-core ];
