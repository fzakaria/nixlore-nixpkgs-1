From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.dissect: 3.17.1 -> 3.18
Date: Wed, 12 Mar 2025 22:13:26 +0000
Message-ID: <389372.patch.9d1809c34839@nixpkgs.nixlore.dev>
In-Reply-To: <389372@nixpkgs.nixlore.dev>
References: <389372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389372/commits/9d1809c348395f23f205b1e526e93883c29d2617
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fox-it/dissect/compare/refs/tags/3.17.1...3.18

Changelog: https://github.com/fox-it/dissect/releases/tag/3.18
---
 pkgs/development/python-modules/dissect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect/default.nix b/pkgs/development/python-modules/dissect/default.nix
index ef7a96c85773..9bc99f3c1615 100644
--- a/pkgs/development/python-modules/dissect/default.nix
+++ b/pkgs/development/python-modules/dissect/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "dissect";
-  version = "3.17.1";
+  version = "3.18";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "fox-it";
     repo = "dissect";
     tag = version;
-    hash = "sha256-sD3NeZxc6VKo/tn16YVWZYk3hlOVtSf/xtzEuhXW5vs=";
+    hash = "sha256-3yy7BA6FJgAdn2lMSJgyFeVDxJg0f0RWsekkqiqxd7M=";
   };
 
   pythonRelaxDeps = true;
