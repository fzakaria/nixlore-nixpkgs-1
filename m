From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.dockerspawner: 13.0.0 -> 14.0.0
Date: Sat, 15 Feb 2025 01:09:06 +0000
Message-ID: <382180.patch.54d55d16059d@nixpkgs.nixlore.dev>
In-Reply-To: <382180@nixpkgs.nixlore.dev>
References: <382180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382180/commits/54d55d16059d0fe591f153925fda5093621c3b48
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterhub/dockerspawner/blob/14.0.0/docs/source/changelog.md
---
 pkgs/development/python-modules/dockerspawner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dockerspawner/default.nix b/pkgs/development/python-modules/dockerspawner/default.nix
index d90710fc3d84..c9649bae45f2 100644
--- a/pkgs/development/python-modules/dockerspawner/default.nix
+++ b/pkgs/development/python-modules/dockerspawner/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "dockerspawner";
-  version = "13.0.0";
+  version = "14.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-POlTZ9luS9wQ/vt9w8VMfTEqGzg/DhfB45ePfvnyito=";
+    hash = "sha256-VkHUdj7MeMGxw8diG/6IwFVZaJPkO+f2buDcysBsHSo=";
   };
 
   nativeBuildInputs = [ setuptools ];
