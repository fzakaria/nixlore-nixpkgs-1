From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pypalazzetti: 0.1.15 -> 0.1.16
Date: Sat, 11 Jan 2025 09:00:06 +0000
Message-ID: <372871.patch.0c09c48e61c7@nixpkgs.nixlore.dev>
In-Reply-To: <372871@nixpkgs.nixlore.dev>
References: <372871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372871/commits/0c09c48e61c70fe2d312977d18b9cb94a950be16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dotvav/py-palazzetti-api/compare/refs/tags/v0.1.15...v0.1.16

Changelog: https://github.com/dotvav/py-palazzetti-api/blob/refs/tags/v0.1.16/CHANGELOG.md
---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 335e1a0bc9ce..ad588f95e455 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.1.15";
+  version = "0.1.16";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     tag = "v${version}";
-    hash = "sha256-gqJZVlX060BMbTbkbpK6UMnM71Mr06sNHX++ObI3Y5Y=";
+    hash = "sha256-JYTrZ1Ty9y+yvoeVXus1qqNFnB0NmczCz6Kq2PjpiLk=";
   };
 
   build-system = [ setuptools ];
