From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.coffea: 2024.8.2 -> 2024.8.3
Date: Fri, 30 Aug 2024 17:41:57 +0000
Message-ID: <338440.patch.933091337986@nixpkgs.nixlore.dev>
In-Reply-To: <338440@nixpkgs.nixlore.dev>
References: <338440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338440/commits/93309133798633703c436ac09864b8ceff6b547a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoffeaTeam/coffea/compare/refs/tags/v2024.8.2...v2024.8.3

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v2024.8.3
---
 pkgs/development/python-modules/coffea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 72f54424756c..b7713f9a025f 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage rec {
   pname = "coffea";
-  version = "2024.8.2";
+  version = "2024.8.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     owner = "CoffeaTeam";
     repo = "coffea";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Lgen4HNZpnd+IDXRHk3U0kFiFZh72RcqAOIg+eyd150=";
+    hash = "sha256-aOe1U0IWQIgTJgUAs6WZWQmYnOTzdS+hRlK9QgU3qqk=";
   };
 
   build-system = [
