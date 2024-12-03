From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.librouteros: 3.3.0 -> 3.3.1
Date: Tue, 03 Dec 2024 22:45:23 +0000
Message-ID: <361580.patch.cec1aec3946e@nixpkgs.nixlore.dev>
In-Reply-To: <361580@nixpkgs.nixlore.dev>
References: <361580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361580/commits/cec1aec3946e2b677cb466b53fe9e7e3fcdaba88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luqasz/librouteros/compare/refs/tags/3.3.0...3.3.1

Changelog: https://github.com/luqasz/librouteros/blob/3.3.1/CHANGELOG.rst
---
 pkgs/development/python-modules/librouteros/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/librouteros/default.nix b/pkgs/development/python-modules/librouteros/default.nix
index c1892e247860..069a353dd0b0 100644
--- a/pkgs/development/python-modules/librouteros/default.nix
+++ b/pkgs/development/python-modules/librouteros/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "librouteros";
-  version = "3.3.0";
+  version = "3.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "luqasz";
     repo = "librouteros";
     rev = "refs/tags/${version}";
-    hash = "sha256-dbeKJ3iG0eEW+sJJoZmQXyUad6mPhIlCAdJyQZT+CCQ=";
+    hash = "sha256-vwM7psrb+7ww+oAc3l7y1YkNzgLyxX2VvHbLxcqQypo=";
   };
 
   build-system = [ poetry-core ];
