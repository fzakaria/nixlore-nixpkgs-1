From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.jupyterlab-server: 2.25.0 -> 2.25.1
Date: Sun, 12 Nov 2023 09:38:55 +0000
Message-ID: <267010.patch.64b305352ebd@nixpkgs.nixlore.dev>
In-Reply-To: <267010@nixpkgs.nixlore.dev>
References: <267010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267010/commits/64b305352ebdbf941e3986f41a580a484b0028f9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterlab/jupyterlab_server/blob/v2.25.1/CHANGELOG.md
---
 .../python-modules/jupyterlab-server/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-server/default.nix b/pkgs/development/python-modules/jupyterlab-server/default.nix
index cb953ae7d684..e81e67427377 100644
--- a/pkgs/development/python-modules/jupyterlab-server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-server/default.nix
@@ -20,15 +20,15 @@
 
 buildPythonPackage rec {
   pname = "jupyterlab-server";
-  version = "2.25.0";
+  version = "2.25.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "jupyterlab_server";
     inherit version;
-    hash = "sha256-d8Lx8oLWEPleSW4g1b8dKncGgm37exjzN4rihw0nL7c=";
+    hash = "sha256-ZJEoOwAAaY6uGjjEhQeTBWDfz3RhrqABU2hpiqs03Zw=";
   };
 
   nativeBuildInputs = [
