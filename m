From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-ipmi: 0.5.5 -> 0.5.7
Date: Thu, 31 Oct 2024 22:41:38 +0000
Message-ID: <352730.patch.fd0bb4f5d422@nixpkgs.nixlore.dev>
In-Reply-To: <352730@nixpkgs.nixlore.dev>
References: <352730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352730/commits/fd0bb4f5d42290abbd0d5d044d05e8fb6a6a7404
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kontron/python-ipmi/compare/refs/tags/0.5.5...0.5.7
---
 pkgs/development/python-modules/python-ipmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipmi/default.nix b/pkgs/development/python-modules/python-ipmi/default.nix
index 2e644fa1dc82..af7cd125befb 100644
--- a/pkgs/development/python-modules/python-ipmi/default.nix
+++ b/pkgs/development/python-modules/python-ipmi/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "python-ipmi";
-  version = "0.5.5";
+  version = "0.5.7";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "kontron";
     repo = "python-ipmi";
     rev = "refs/tags/${version}";
-    hash = "sha256-G5FcFHtyN8bXMjj/yfJgzcfmV1mxQ9lu3GM3XMeTWVU=";
+    hash = "sha256-vwjVUkTeVC1On1I1BtM0kBbne6CbX/6Os1+HA8WN9jU=";
   };
 
   postPatch = ''
