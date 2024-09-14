From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ndspy: 4.1.0 -> 4.2.0
Date: Sat, 14 Sep 2024 16:50:14 +0000
Message-ID: <341879.patch.7478ee57973c@nixpkgs.nixlore.dev>
In-Reply-To: <341879@nixpkgs.nixlore.dev>
References: <341879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341879/commits/7478ee57973cfa7f58612cd1f57d5e2f11a48921
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ndspy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
index 2a5ef941e1b3..e6539d7caecb 100644
--- a/pkgs/development/python-modules/ndspy/default.nix
+++ b/pkgs/development/python-modules/ndspy/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "ndspy";
-  version = "4.1.0";
+  version = "4.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -16,8 +16,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "RoadrunnerWMC";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-V7phRZCA0WbUpYLgS/4nJbje/JM61RksDUZQ2pnbQyU=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-PQONVEuh5Fg2LHr4gq0XTGcOpps/s9FSgoyDn4BCcik=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
