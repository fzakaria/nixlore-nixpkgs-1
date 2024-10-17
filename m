From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wxpython: 4.2.1 -> 4.2.2
Date: Thu, 17 Oct 2024 19:38:59 +0000
Message-ID: <349353.patch.44b57e5e9024@nixpkgs.nixlore.dev>
In-Reply-To: <349353@nixpkgs.nixlore.dev>
References: <349353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349353/commits/44b57e5e902411b636aa0e2d5eee366d473defce
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wxWidgets/Phoenix/compare/wxPython-4.2.1...wxPython-4.2.2
Changelog: https://github.com/wxWidgets/Phoenix/blob/wxPython-4.2.2/CHANGES.rst
---
 pkgs/development/python-modules/wxpython/4.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 89eac63a4a7e..6f313206c4cd 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -42,13 +42,13 @@
 
 buildPythonPackage rec {
   pname = "wxpython";
-  version = "4.2.1";
+  version = "4.2.2";
   format = "other";
 
   src = fetchPypi {
     pname = "wxPython";
     inherit version;
-    hash = "sha256-5I3iEaZga/By7D+neHcda3RsALf0uXDrWHKN31bRPVw=";
+    hash = "sha256-XbywZQ9n/cLFlleVolX/qj17CfsUmqjaLQ2apE444ro=";
   };
 
   patches = [
