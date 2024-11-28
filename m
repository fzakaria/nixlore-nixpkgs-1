From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.halohome: 0.6.0 -> 0.7.0
Date: Thu, 28 Nov 2024 22:02:39 +0000
Message-ID: <359990.patch.51c0f230d5f0@nixpkgs.nixlore.dev>
In-Reply-To: <359990@nixpkgs.nixlore.dev>
References: <359990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359990/commits/51c0f230d5f0c4ee9726e9663a16acbb0341d32c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nayaverdier/halohome/compare/refs/tags/0.6.0...0.7.0

Changelog: https://github.com/nayaverdier/halohome/blob/0.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/halohome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/halohome/default.nix b/pkgs/development/python-modules/halohome/default.nix
index bbb445b4eb5f..1308fe4658d4 100644
--- a/pkgs/development/python-modules/halohome/default.nix
+++ b/pkgs/development/python-modules/halohome/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "halohome";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "nayaverdier";
     repo = "halohome";
     rev = "refs/tags/${version}";
-    hash = "sha256-oGwg9frE5LaUxmXjwaD0ZtY6D8D7f8tH0knZDaSm+XI=";
+    hash = "sha256-JOQ2q5lbdVTerXPt6QHBiTG9PzN9LiuLcN+XnOoyYjA=";
   };
 
   build-system = [ setuptools ];
