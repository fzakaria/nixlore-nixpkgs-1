From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyvesync: 2.1.12 -> 2.1.13
Date: Fri, 25 Oct 2024 21:23:16 +0000
Message-ID: <351277.patch.e8036db74ca0@nixpkgs.nixlore.dev>
In-Reply-To: <351277@nixpkgs.nixlore.dev>
References: <351277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351277/commits/e8036db74ca09a6a49560b47d8de141ca0bc304e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/webdjoe/pyvesync/releases/tag/2.1.13
---
 pkgs/development/python-modules/pyvesync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvesync/default.nix b/pkgs/development/python-modules/pyvesync/default.nix
index d8f370167ba2..34e226668205 100644
--- a/pkgs/development/python-modules/pyvesync/default.nix
+++ b/pkgs/development/python-modules/pyvesync/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyvesync";
-  version = "2.1.12";
+  version = "2.1.13";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-k9eAbHFFo5rFYTNVxN4qEFnW2zmXThr3Ki1lZtj9V/g=";
+    hash = "sha256-T/tXmNaej7XVJk6rBNZNKQXGjsiZe1Jqkv7WeRJNRo0=";
   };
 
   propagatedBuildInputs = [ requests ];
