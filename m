From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.jupyterlab: 4.3.6 -> 4.4.1
Date: Sun, 27 Apr 2025 17:33:13 +0000
Message-ID: <402327.patch.997ad9005be6@nixpkgs.nixlore.dev>
In-Reply-To: <402327@nixpkgs.nixlore.dev>
References: <402327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402327/commits/997ad9005be6f0848130d01cf6a1868546ed3a2a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterlab/jupyterlab/blob/v4.4.1/CHANGELOG.md
---
 pkgs/development/python-modules/jupyterlab/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index f77549abf019..34a8fa417a8d 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -24,14 +24,12 @@
 
 buildPythonPackage rec {
   pname = "jupyterlab";
-  version = "4.3.6";
+  version = "4.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KQD/2/yp7TfErX/do+t2WC/ZRdRpYq86xkdBri1rL/Q=";
+    hash = "sha256-x1xPMwVvvYTwsx60RiKgDHpfmBuFrf6xmKg3IfBGWAg=";
   };
 
   build-system = [
