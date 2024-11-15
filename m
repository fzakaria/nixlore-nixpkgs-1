From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mitmproxy: relax passlib
Date: Fri, 15 Nov 2024 10:52:52 +0000
Message-ID: <356144.patch.46fe4454eb32@nixpkgs.nixlore.dev>
In-Reply-To: <356144@nixpkgs.nixlore.dev>
References: <356144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356144/commits/46fe4454eb326e160fb1a94248e87dcb7c067926
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #355902
---
 pkgs/development/python-modules/mitmproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 93a77b49a8e2..be1d7f8f23fb 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -57,8 +57,8 @@ buildPythonPackage rec {
     hash = "sha256-f5TudaLlHtIMAvS7s5mWgqpdi7/vWNF0EdlYNuG67hM=";
   };
 
-
   pythonRelaxDeps = [
+    "passlib"
     "protobuf"
     "urwid"
   ];
