From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.webexpythonsdk: 2.0.2 -> 2.0.3
Date: Sat, 11 Jan 2025 09:29:26 +0000
Message-ID: <372879.patch.81a3d785ea56@nixpkgs.nixlore.dev>
In-Reply-To: <372879@nixpkgs.nixlore.dev>
References: <372879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372879/commits/81a3d785ea561be7810e2dbbffe6fe7f67dac855
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WebexCommunity/WebexPythonSDK/compare/refs/tags/v2.0.2...v2.0.3

Changelog: https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/v2.0.3
---
 pkgs/development/python-modules/webexpythonsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webexpythonsdk/default.nix b/pkgs/development/python-modules/webexpythonsdk/default.nix
index 7452b9d2b95d..745b9cc95f46 100644
--- a/pkgs/development/python-modules/webexpythonsdk/default.nix
+++ b/pkgs/development/python-modules/webexpythonsdk/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "webexpythonsdk";
-  version = "2.0.2";
+  version = "2.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "WebexCommunity";
     repo = "WebexPythonSDK";
     tag = "v${version}";
-    hash = "sha256-sqyfFnGZ4W2h/sHY3J+XH4TbbTkrlx9/x9NGKPzHhKo=";
+    hash = "sha256-E66LwqzNWYAxnB8y5t8JHH4oVVXvheO7tteHWqrRRt8=";
   };
 
   build-system = [
