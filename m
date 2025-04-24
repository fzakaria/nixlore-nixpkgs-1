From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pymiele: 0.2.0 -> 0.3.6
Date: Thu, 24 Apr 2025 11:04:51 +0000
Message-ID: <401406.patch.0506bb52a0fe@nixpkgs.nixlore.dev>
In-Reply-To: <401406@nixpkgs.nixlore.dev>
References: <401406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401406/commits/0506bb52a0feec5724697e52bfef1c443674b2cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astrandb/pymiele/releases/tag/v0.3.6
---
 pkgs/development/python-modules/pymiele/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymiele/default.nix b/pkgs/development/python-modules/pymiele/default.nix
index 46025035e6a2..f45790aba2d0 100644
--- a/pkgs/development/python-modules/pymiele/default.nix
+++ b/pkgs/development/python-modules/pymiele/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pymiele";
-  version = "0.2.0";
+  version = "0.3.6";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/iUpbvD77MURTltnStm47PEqXnfVuHf4m3+h9V2cn68=";
+    hash = "sha256-KXE9sLMEHh4F0n8awYkwG9zUhUJKpeKMKN9BL8gM+JQ=";
   };
 
   build-system = [ setuptools ];
