From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yappi: 1.6.4 -> 1.6.10
Date: Sun, 08 Dec 2024 04:48:23 +0000
Message-ID: <363060.patch.5c08bcc4ee65@nixpkgs.nixlore.dev>
In-Reply-To: <363060@nixpkgs.nixlore.dev>
References: <363060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363060/commits/5c08bcc4ee65e07619a8340ed8a0e83ed45d3e43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yappi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/yappi/default.nix b/pkgs/development/python-modules/yappi/default.nix
index 2120be04acc9..3590f22ba67a 100644
--- a/pkgs/development/python-modules/yappi/default.nix
+++ b/pkgs/development/python-modules/yappi/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "yappi";
-  version = "1.6.4";
+  version = "1.6.10";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,8 +18,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sumerc";
     repo = "yappi";
-    rev = "refs/tags/${version}";
-    hash = "sha256-3lGbFDu7sk83KrSHo6qZxHT2dxPWtT8yfXXQO1GbteU=";
+    tag = version;
+    hash = "sha256-RVa8IzyRuIQMfI0DhKdybJBBwqmyc2KI8XjD0PKQ8M8=";
   };
 
   patches = [ ./tests.patch ];
