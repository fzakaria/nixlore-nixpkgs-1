From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aio-georss-client: 0.13 -> 0.14
Date: Thu, 17 Oct 2024 21:27:34 +0000
Message-ID: <349376.patch.d088e72568ae@nixpkgs.nixlore.dev>
In-Reply-To: <349376@nixpkgs.nixlore.dev>
References: <349376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349376/commits/d088e72568ae4d04bac418367bc92d4edce29633
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exxamalte/python-aio-georss-client/compare/refs/tags/v0.13...v0.14

Changelog: https://github.com/exxamalte/python-aio-georss-client/blob/v0.14/CHANGELOG.md
---
 pkgs/development/python-modules/aio-georss-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-georss-client/default.nix b/pkgs/development/python-modules/aio-georss-client/default.nix
index 25bb352c7976..2dc971567df3 100644
--- a/pkgs/development/python-modules/aio-georss-client/default.nix
+++ b/pkgs/development/python-modules/aio-georss-client/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "aio-georss-client";
-  version = "0.13";
+  version = "0.14";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "exxamalte";
     repo = "python-aio-georss-client";
     tag = "v${version}";
-    hash = "sha256-2qo5G/L2yh/6IXswkOyrCYnBNLDLx3EOpR53lnnpNOo=";
+    hash = "sha256-d5QKF/aDLzZ2/Pbm6VygsSYWab7Jqs/5zTeKHg6Zr74=";
   };
 
   __darwinAllowLocalNetworking = true;
