From: "Mohammed Naser" <mnaser@vexxhost.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.black: 23.11.0 -> 24.1.1
Date: Wed, 31 Jan 2024 19:27:40 +0000
Message-ID: <285340.patch.0f51274e69d5@nixpkgs.nixlore.dev>
In-Reply-To: <285340@nixpkgs.nixlore.dev>
References: <285340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285340/commits/0f51274e69d591eba28c3537fdba8edae075b888
X-GitHub-Login: mnaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psf/black/blob/24.1.1/CHANGES.md
---
 pkgs/development/python-modules/black/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 52cc36e989cc..ef1dc975f627 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "black";
-  version = "23.11.0";
+  version = "24.1.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TGiFWCX/Qy0ZcimEb5cbxNZmbOkEkuWwIBO8rKTZqwU=";
+    hash = "sha256-SLV2Dcv+XPl/1PuiOUZoHzqBUUxquKRbUNpnrI+8bHs";
   };
 
   nativeBuildInputs = [
