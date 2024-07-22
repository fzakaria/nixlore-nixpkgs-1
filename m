From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.html-sanitizer: 2.3.1 -> 2.4.4
Date: Mon, 22 Jul 2024 18:52:41 +0000
Message-ID: <329219.patch.d5b23b1e24a9@nixpkgs.nixlore.dev>
In-Reply-To: <329219@nixpkgs.nixlore.dev>
References: <329219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329219/commits/d5b23b1e24a9860f65973c5757e10af291a7b691
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html-sanitizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index 71b174c87735..5a3ff0947db8 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "html-sanitizer";
-  version = "2.3.1";
+  version = "2.4.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "matthiask";
     repo = "html-sanitizer";
     rev = "refs/tags/${version}";
-    hash = "sha256-NWJLD70783Ie6efyCvGopxMIlP3rLz0uM/D1rLQwBXE=";
+    hash = "sha256-6OWFLsuefeDzQ1uHnLmboKDgrbY/xJCwqsSQlDaJlRs=";
   };
 
   nativeBuildInputs = [ hatchling ];
