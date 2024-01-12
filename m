From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.arris-tg2492lg: 2.1.0 -> 2.2.0
Date: Fri, 12 Jan 2024 19:50:06 +0000
Message-ID: <280568.patch.396846082cf5@nixpkgs.nixlore.dev>
In-Reply-To: <280568@nixpkgs.nixlore.dev>
References: <280568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280568/commits/396846082cf5e1c1a23e5c322a46cb73e7de3bab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vanbalken/arris-tg2492lg/compare/2.1.0...2.2.0
---
 pkgs/development/python-modules/arris-tg2492lg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arris-tg2492lg/default.nix b/pkgs/development/python-modules/arris-tg2492lg/default.nix
index 78239b1a4af6..e0c938b1755e 100644
--- a/pkgs/development/python-modules/arris-tg2492lg/default.nix
+++ b/pkgs/development/python-modules/arris-tg2492lg/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "arris-tg2492lg";
-  version = "2.1.0";
+  version = "2.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "vanbalken";
     repo = pname;
     rev = version;
-    hash = "sha256-C1o9HWWJ/G/7Pp6I0FbRmX2PQvUJx71L9wHRkUMtnL4=";
+    hash = "sha256-MQq9jMUoJgqaY0f9YIbhME2kO+ektPqBnT9REg3qDpg=";
   };
 
   propagatedBuildInputs = [
