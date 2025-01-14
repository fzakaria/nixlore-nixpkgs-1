From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.swisshydrodata: 0.2.1 -> 0.2.2
Date: Tue, 14 Jan 2025 19:45:49 +0000
Message-ID: <373824.patch.7028b60f82b0@nixpkgs.nixlore.dev>
In-Reply-To: <373824@nixpkgs.nixlore.dev>
References: <373824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373824/commits/7028b60f82b0283d37c882a3cb68a95c8093890f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bouni/swisshydrodata/compare/refs/tags/0.2.1...0.2.2

Changelog: https://github.com/Bouni/swisshydrodata/releases/tag/0.2.2
---
 pkgs/development/python-modules/swisshydrodata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swisshydrodata/default.nix b/pkgs/development/python-modules/swisshydrodata/default.nix
index ea4baa93a311..36be0e125dc0 100644
--- a/pkgs/development/python-modules/swisshydrodata/default.nix
+++ b/pkgs/development/python-modules/swisshydrodata/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "swisshydrodata";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Bouni";
     repo = "swisshydrodata";
     tag = version;
-    hash = "sha256-RcVwo61HZ02JEOHsSY/W8j2OTBN25oR2JunLZ5i6yVI=";
+    hash = "sha256-e3h/FStzhyaI//bRvT57lA6+06hVqhL2aztI115bsvU=";
   };
 
   build-system = [ setuptools ];
