From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyvesync: 2.1.13 -> 2.1.14
Date: Fri, 25 Oct 2024 21:23:17 +0000
Message-ID: <351277.patch.61f59208155c@nixpkgs.nixlore.dev>
In-Reply-To: <351277@nixpkgs.nixlore.dev>
References: <351277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351277/commits/61f59208155cf84af342c329441c3d0683ed7e81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/webdjoe/pyvesync/releases/tag/2.1.14
---
 pkgs/development/python-modules/pyvesync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvesync/default.nix b/pkgs/development/python-modules/pyvesync/default.nix
index 34e226668205..cd7ab7e6dc0c 100644
--- a/pkgs/development/python-modules/pyvesync/default.nix
+++ b/pkgs/development/python-modules/pyvesync/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyvesync";
-  version = "2.1.13";
+  version = "2.1.14";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-T/tXmNaej7XVJk6rBNZNKQXGjsiZe1Jqkv7WeRJNRo0=";
+    hash = "sha256-7yx4yw21qBNXG65MYQ9PxgM2cXum2jQiu95JTRFb65c=";
   };
 
   propagatedBuildInputs = [ requests ];
