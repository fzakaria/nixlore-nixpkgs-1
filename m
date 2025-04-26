From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.greenlet: 3.1.1 -> 3.2.1
Date: Sat, 26 Apr 2025 07:39:03 +0000
Message-ID: <401962.patch.4ac319fc9306@nixpkgs.nixlore.dev>
In-Reply-To: <401962@nixpkgs.nixlore.dev>
References: <401962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401962/commits/4ac319fc930625806709bd7c4aa87e3591ccea26
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-greenlet/greenlet/compare/3.1.1...3.2.1

Changelog: https://github.com/python-greenlet/greenlet/blob/3.2.1/CHANGES.rst
---
 pkgs/development/python-modules/greenlet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index 2dd2b9d8fa43..fafa97082a23 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -16,12 +16,12 @@
 let
   greenlet = buildPythonPackage rec {
     pname = "greenlet";
-    version = "3.1.1";
+    version = "3.2.1";
     pyproject = true;
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-TOOsbNtq33lGR11+8xd3wm2UvMw3fgcKeYa9LVxRVGc=";
+      hash = "sha256-n03UtJRrFLs78Dj4Hh0uU1t9lPGypZ/boSk82cGgpNc=";
     };
 
     build-system = [ setuptools ];
