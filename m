From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.volkszaehler: 0.5.0 -> 0.5.2
Date: Tue, 04 Mar 2025 08:37:48 +0000
Message-ID: <386946.patch.86a906f92437@nixpkgs.nixlore.dev>
In-Reply-To: <386946@nixpkgs.nixlore.dev>
References: <386946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386946/commits/86a906f92437f0e45647cd3e43ebb89ef6bef7cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-volkszaehler/compare/refs/tags/0.5.0...0.5.2

Changelog: https://github.com/home-assistant-ecosystem/python-volkszaehler/releases/tag/0.5.2
---
 pkgs/development/python-modules/volkszaehler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volkszaehler/default.nix b/pkgs/development/python-modules/volkszaehler/default.nix
index f0314123b431..a05f22c3958b 100644
--- a/pkgs/development/python-modules/volkszaehler/default.nix
+++ b/pkgs/development/python-modules/volkszaehler/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "volkszaehler";
-  version = "0.5.0";
+  version = "0.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "home-assistant-ecosystem";
     repo = "python-volkszaehler";
     tag = version;
-    hash = "sha256-7SB0x0BO9SMeMG1M/hH4fX7oDbtwPgCzyRrrUq1/WPo=";
+    hash = "sha256-2XOV+Cft7xLIDNDpwNc+F8VasCYD8XEkxnwW0iS/p9U=";
   };
 
   build-system = [ setuptools ];
