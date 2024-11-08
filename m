From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.zigpy-znp: 0.14.2 -> 0.14.3
Date: Fri, 08 Nov 2024 22:41:21 +0000
Message-ID: <354622.patch.379a8d77ad5b@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/379a8d77ad5b219aa9c37cb8a7a7c68f71b4a134
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy-znp/compare/v0.14.2...v0.14.3

Changelog: https://github.com/zigpy/zigpy-znp/releases/tag/v0.14.3
---
 pkgs/development/python-modules/zigpy-znp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-znp/default.nix b/pkgs/development/python-modules/zigpy-znp/default.nix
index a8ccfebf8651..ce72e4f7a79a 100644
--- a/pkgs/development/python-modules/zigpy-znp/default.nix
+++ b/pkgs/development/python-modules/zigpy-znp/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "zigpy-znp";
-  version = "0.14.2";
+  version = "0.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-znp";
     tag = "v${version}";
-    hash = "sha256-B4AyCLuhKUdQ0nzwFy5xWXpzR31R50lcC5EJMIJfDKE=";
+    hash = "sha256-XH/nStEGI7jmhwT5JhII4Mc+uO7B9Ur3s5MLvUOFl9c=";
   };
 
   postPatch = ''
