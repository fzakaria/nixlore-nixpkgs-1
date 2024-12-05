From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] python312Packages.jupyter-collaboration: 3.0.0 -> 3.0.1
Date: Thu, 05 Dec 2024 14:28:23 +0000
Message-ID: <362093.patch.8c529a8317a5@nixpkgs.nixlore.dev>
In-Reply-To: <362093@nixpkgs.nixlore.dev>
References: <362093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362093/commits/8c529a8317a5c6bdd4dbe8641e2668d67f6bac7e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterlab/jupyter_collaboration/blob/v3.0.1/CHANGELOG.md
---
 .../python-modules/jupyter-collaboration/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-collaboration/default.nix b/pkgs/development/python-modules/jupyter-collaboration/default.nix
index 4f6e29fee66d..3a0b9b6670c9 100644
--- a/pkgs/development/python-modules/jupyter-collaboration/default.nix
+++ b/pkgs/development/python-modules/jupyter-collaboration/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage rec {
   pname = "jupyter-collaboration";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "jupyter_collaboration";
     inherit version;
-    hash = "sha256-eewAsh/EI8DV4FNWgjEhT61RUbaYE6suOAny4bf1CCw=";
+    hash = "sha256-fwnoAja/3P5Q+K8x1+5HLUWIdofebNxxx6PdQFIZjNU=";
   };
 
   build-system = [ hatchling ];
