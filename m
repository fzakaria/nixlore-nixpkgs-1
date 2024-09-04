From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.fritzconnection: 1.13.2 -> 1.14.0
Date: Wed, 04 Sep 2024 07:42:54 +0000
Message-ID: <339457.patch.a26d6b34269c@nixpkgs.nixlore.dev>
In-Reply-To: <339457@nixpkgs.nixlore.dev>
References: <339457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339457/commits/a26d6b34269c78dfb15d58bef32fe3d6328cf885
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kbr/fritzconnection/compare/refs/tags/1.13.2...1.14.0

Changelog: https://fritzconnection.readthedocs.io/en/1.14.0/sources/version_history.html
---
 pkgs/development/python-modules/fritzconnection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index 4ed60bd8a704..90f5bbd62caa 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "fritzconnection";
-  version = "1.13.2";
+  version = "1.14.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "kbr";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-nWXtXhF2pUBxHdrivi4DA7+bFiZPyxb2nqsiN3j4HdI=";
+    hash = "sha256-1LLfSEOKqUIhWIR/RQEG0Bp41d908hAKDlslJlWCHys=";
   };
 
   propagatedBuildInputs = [ requests ];
