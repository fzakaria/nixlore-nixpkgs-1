From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python311Packages.lazr-delegates: 2.0.4 -> 2.1.0
Date: Fri, 03 Nov 2023 15:02:20 +0000
Message-ID: <265243.patch.62ea868312ba@nixpkgs.nixlore.dev>
In-Reply-To: <265243@nixpkgs.nixlore.dev>
References: <265243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265243/commits/62ea868312bac1f6cc01a9996bc35bb658bea879
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.launchpad.net/lazr.delegates/tree/NEWS.rst?h=2.1.0
---
 pkgs/development/python-modules/lazr/delegates.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lazr/delegates.nix b/pkgs/development/python-modules/lazr/delegates.nix
index d13640f9c116..e0b03e693194 100644
--- a/pkgs/development/python-modules/lazr/delegates.nix
+++ b/pkgs/development/python-modules/lazr/delegates.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "lazr-delegates";
-  version = "2.0.4";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "lazr.delegates";
     inherit version;
-    hash = "sha256-3e0wLHv85Xmq2NXi8uNnLckgzI2RAVqQRderJAuituU=";
+    hash = "sha256-UNT7iHK5UuV6SOEmEOVQ+jBm7rV8bGx1tqUUJBi6wZw=";
   };
 
   nativeBuildInputs = [
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Easily write objects that delegate behavior";
     homepage = "https://launchpad.net/lazr.delegates";
-    changelog = "https://git.launchpad.net/lazr.delegates/tree/lazr/delegates/docs/NEWS.rst?h=${version}";
+    changelog = "https://git.launchpad.net/lazr.delegates/tree/NEWS.rst?h=${version}";
     license = licenses.lgpl3Only;
   };
 }
