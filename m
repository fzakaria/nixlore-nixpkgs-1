From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.webexpythonsdk: 2.0.1 -> 2.0.2
Date: Tue, 17 Dec 2024 07:59:14 +0000
Message-ID: <365808.patch.49e34c8925d8@nixpkgs.nixlore.dev>
In-Reply-To: <365808@nixpkgs.nixlore.dev>
References: <365808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365808/commits/49e34c8925d8e2173ce16b9fcdbcfa7dc3acd899
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: WebexCommunity/WebexPythonSDK@None...v2.0.2

Changelog: https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/v2.0.2
---
 .../python-modules/webexpythonsdk/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/webexpythonsdk/default.nix b/pkgs/development/python-modules/webexpythonsdk/default.nix
index fb14d7ab164c..7452b9d2b95d 100644
--- a/pkgs/development/python-modules/webexpythonsdk/default.nix
+++ b/pkgs/development/python-modules/webexpythonsdk/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "webexpythonsdk";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
-    owner = "CiscoDevNet";
+    owner = "WebexCommunity";
     repo = "WebexPythonSDK";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-ENAUUicVO/Br7k+RFHCGzQ7BIG0CP7jTYM3tzs5EAZQ=";
+    tag = "v${version}";
+    hash = "sha256-sqyfFnGZ4W2h/sHY3J+XH4TbbTkrlx9/x9NGKPzHhKo=";
   };
 
   build-system = [
