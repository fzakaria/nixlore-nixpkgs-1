From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.forecast-solar: 4.0.0 -> 4.1.0
Date: Sat, 05 Apr 2025 08:13:45 +0000
Message-ID: <396251.patch.580b429fe1e2@nixpkgs.nixlore.dev>
In-Reply-To: <396251@nixpkgs.nixlore.dev>
References: <396251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396251/commits/580b429fe1e2951790e588c273d05c1f845280de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/forecast_solar/compare/refs/tags/v4.0.0...v4.1.0

Changelog: https://github.com/home-assistant-libs/forecast_solar/releases/tag/v4.1.0
---
 pkgs/development/python-modules/forecast-solar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/forecast-solar/default.nix b/pkgs/development/python-modules/forecast-solar/default.nix
index 92ad357367f7..ce8b07eb1065 100644
--- a/pkgs/development/python-modules/forecast-solar/default.nix
+++ b/pkgs/development/python-modules/forecast-solar/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "forecast-solar";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "forecast_solar";
     tag = "v${version}";
-    hash = "sha256-lWP4ZG195IuP8E9n53EkvdIs3aVTYeEc171Yh3EngOI=";
+    hash = "sha256-1oPcYEwjkkK+hAemUXaG/LFleBtsjbPUZ1b2W9/BNlg=";
   };
 
   build-system = [ poetry-core ];
