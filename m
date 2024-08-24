From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.wagtail: 6.0.5 -> 6.0.6
Date: Sat, 24 Aug 2024 19:54:04 +0000
Message-ID: <337082.patch.8e67536f766e@nixpkgs.nixlore.dev>
In-Reply-To: <337082@nixpkgs.nixlore.dev>
References: <337082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337082/commits/8e67536f766ec87dcc50e8c48b9deb27690606b0
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addressing CVE-2024-39317
---
 pkgs/development/python-modules/wagtail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 0de6db400c0e..73b4eca14ad7 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "wagtail";
-  version = "6.0.5";
+  version = "6.0.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rd6cDLhUAGZMdP2+5AUttvdHQSxYnwbEoxfovBA/oOw=";
+    hash = "sha256-wAoF60zuHku/51UOMOwSHs21FD4yjXWqpYa5Pf9dG5U=";
   };
 
   postPatch = ''
