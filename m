From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.coffea: 2024.8.1 -> 2024.8.2
Date: Thu, 29 Aug 2024 15:26:45 +0000
Message-ID: <338205.patch.57945da2aa05@nixpkgs.nixlore.dev>
In-Reply-To: <338205@nixpkgs.nixlore.dev>
References: <338205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338205/commits/57945da2aa056d0321ba2d5a67bc9a1ce6ee75db
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoffeaTeam/coffea/compare/refs/tags/v2024.8.1...v2024.8.2

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v2024.8.2
---
 pkgs/development/python-modules/coffea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 12362b4dc16f..72f54424756c 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage rec {
   pname = "coffea";
-  version = "2024.8.1";
+  version = "2024.8.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     owner = "CoffeaTeam";
     repo = "coffea";
     rev = "refs/tags/v${version}";
-    hash = "sha256-tFNBtjIxcn+Ux+QNWBbRCmCkgMuddodnKmeRCfT3PEs=";
+    hash = "sha256-Lgen4HNZpnd+IDXRHk3U0kFiFZh72RcqAOIg+eyd150=";
   };
 
   build-system = [
