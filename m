From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312Packages.jupyterlab: 4.3.4 -> 4.3.5
Date: Sat, 15 Feb 2025 01:09:08 +0000
Message-ID: <382180.patch.4319ab55cd0f@nixpkgs.nixlore.dev>
In-Reply-To: <382180@nixpkgs.nixlore.dev>
References: <382180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382180/commits/4319ab55cd0f0afe580161439d7270b35d49f2ff
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterlab/jupyterlab/blob/v4.3.5/CHANGELOG.md
---
 pkgs/development/python-modules/jupyterlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index 119d1decc47b..fd673ddcf989 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "jupyterlab";
-  version = "4.3.4";
+  version = "4.3.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8LubCaBHZuNCPMzC/CMWmqL/7c34cT6eD7M8rAtoWdA=";
+    hash = "sha256-x3m/cs7QB9fSnVvO8Sjn/dqW6mkpnhmwSkNjWn1kH50=";
   };
 
   build-system = [
