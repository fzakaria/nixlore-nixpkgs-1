From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.python-magnumclient: add missing stevedore dependency
Date: Sun, 13 Apr 2025 12:03:49 +0000
Message-ID: <398339.patch.8d1ab7dfcfe0@nixpkgs.nixlore.dev>
In-Reply-To: <398339@nixpkgs.nixlore.dev>
References: <398339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398339/commits/8d1ab7dfcfe0077d70ad0685bb00367df984a1dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-magnumclient/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-magnumclient/default.nix b/pkgs/development/python-modules/python-magnumclient/default.nix
index 3c010d2b12cc..52de2da2cbf0 100644
--- a/pkgs/development/python-modules/python-magnumclient/default.nix
+++ b/pkgs/development/python-modules/python-magnumclient/default.nix
@@ -24,6 +24,7 @@
   setuptools,
   sphinxHook,
   stestr,
+  stevedore,
   testtools,
 }:
 
@@ -67,6 +68,7 @@ buildPythonPackage rec {
     oslo-utils
     prettytable
     requests
+    stevedore
   ];
 
   nativeCheckInputs = [
