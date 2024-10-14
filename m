From: "Anders Pearson" <anders@thraxil.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyproject-api: 1.7.1 -> 1.8.0
Date: Mon, 14 Oct 2024 17:33:18 +0000
Message-ID: <348581.patch.a3f2bbae1765@nixpkgs.nixlore.dev>
In-Reply-To: <348581@nixpkgs.nixlore.dev>
References: <348581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348581/commits/a3f2bbae1765689c9b76ef189dd7684fe93fb882
X-GitHub-Login: thraxil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simple version bump.

https://github.com/tox-dev/pyproject-api/releases
---
 pkgs/development/python-modules/pyproject-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyproject-api/default.nix b/pkgs/development/python-modules/pyproject-api/default.nix
index 746fd660e0d2..7c32305b9496 100644
--- a/pkgs/development/python-modules/pyproject-api/default.nix
+++ b/pkgs/development/python-modules/pyproject-api/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "pyproject-api";
-  version = "1.7.1";
+  version = "1.8.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "tox-dev";
     repo = "pyproject-api";
     rev = "refs/tags/${version}";
-    hash = "sha256-TQ6cRkGnZpNchu+eL8gyUYbzp/7NWhG+LWeI8Hq52ok=";
+    hash = "sha256-zFV44xqbwe1QsIVurvsjqY+zxC+X2hCljZ5u70kNTSU=";
   };
 
   outputs = [
