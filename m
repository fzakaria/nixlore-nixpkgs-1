From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pandantic: 0.3.1 -> 1.0.0
Date: Sat, 11 Jan 2025 08:59:59 +0000
Message-ID: <372870.patch.386e58be1889@nixpkgs.nixlore.dev>
In-Reply-To: <372870@nixpkgs.nixlore.dev>
References: <372870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372870/commits/386e58be1889423f4ad644e9c9dc081bb6fe0045
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wesselhuising/pandantic/releases/tag/1.0.0
---
 pkgs/development/python-modules/pandantic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
index 19bfb3896721..bd97970dce9b 100644
--- a/pkgs/development/python-modules/pandantic/default.nix
+++ b/pkgs/development/python-modules/pandantic/default.nix
@@ -13,16 +13,16 @@
 
 buildPythonPackage rec {
   pname = "pandantic";
-  version = "0.3.1";
+  version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "wesselhuising";
     repo = "pandantic";
     tag = version;
-    hash = "sha256-JRhnDVRYX0OV/dZkfqNoS2qFcoHOZHm9QZphF/JhgxM=";
+    hash = "sha256-c108zoKBnjlELCDia8XSsdG8Exa/k7HKyRvcTocndss=";
   };
 
   build-system = [ poetry-core ];
