From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyotgw: 2.2.1 -> 2.2.2
Date: Thu, 17 Oct 2024 21:48:17 +0000
Message-ID: <349393.patch.b11b9a19bf8a@nixpkgs.nixlore.dev>
In-Reply-To: <349393@nixpkgs.nixlore.dev>
References: <349393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349393/commits/b11b9a19bf8a6e4e33224ab498030d105d37d3db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mvn23/pyotgw/compare/refs/tags/2.2.1...2.2.2

Changelog: https://github.com/mvn23/pyotgw/blob/2.2.2/CHANGELOG.md
---
 pkgs/development/python-modules/pyotgw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyotgw/default.nix b/pkgs/development/python-modules/pyotgw/default.nix
index 322e915b9be9..b3d9b6702207 100644
--- a/pkgs/development/python-modules/pyotgw/default.nix
+++ b/pkgs/development/python-modules/pyotgw/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pyotgw";
-  version = "2.2.1";
+  version = "2.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "mvn23";
     repo = "pyotgw";
     rev = "refs/tags/${version}";
-    hash = "sha256-jms7uSeafLxq26E9pyVVXtnW7yYD0OrU4KrXxTXoC4M=";
+    hash = "sha256-BQgRWXBSmB9AzpPeTJP7motJeKF2G0tyqJpbwIwnxwk=";
   };
 
   build-system = [ setuptools ];
