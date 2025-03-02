From: "Derry Tutt" <82726593+everypizza1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update nbxmpp to 6.0.0
Date: Sun, 02 Mar 2025 18:28:21 +0000
Message-ID: <386444.patch.a4f3cf9cf5f2@nixpkgs.nixlore.dev>
In-Reply-To: <386444@nixpkgs.nixlore.dev>
References: <386444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386444/commits/a4f3cf9cf5f24a16c2593fd7427ca1ac5c431abd
X-GitHub-Login: 88572
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbxmpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index b11d97f30ec9..2ab3e2f1ef63 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "nbxmpp";
-  version = "5.0.4";
+  version = "6.0.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "gajim";
     repo = "python-nbxmpp";
     rev = "refs/tags/${version}";
-    hash = "sha256-5UFhR5WYxHJSRk2G5ik1IuNW1ra/IHoU/LNqiA95R94=";
+    hash = "sha256-qy1+N5h2T4mkxuX3aaywuq8WDLuNFH5fDyJf9z57BOg=";
   };
 
   nativeBuildInputs = [
