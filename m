From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gevent: 24.2.1 -> 24.11.1
Date: Sat, 04 Jan 2025 02:50:19 +0000
Message-ID: <370782.patch.57bbec5c5df1@nixpkgs.nixlore.dev>
In-Reply-To: <370782@nixpkgs.nixlore.dev>
References: <370782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370782/commits/57bbec5c5df1b21f8b7f5881e9d204a7b9e67e21
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index 95156b9b9d9a..7dd7b178fb43 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "gevent";
-  version = "24.2.1";
+  version = "24.11.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Qy/Hb2gKz3zxiMLuD106tztjwfAxFMfNijTOu+WqIFY=";
+    hash = "sha256-i9FBkRTp5KPtM6W612av/5o892XLRApYKhs6m8gMGso=";
   };
 
   nativeBuildInputs = [
