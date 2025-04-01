From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.dockerspawner: 13.0.0 -> 14.0.0
Date: Tue, 01 Apr 2025 12:01:59 +0000
Message-ID: <395156.patch.3441b0a5005c@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/3441b0a5005cbaa918fff8de6361a22397439b42
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jupyterhub/dockerspawner/blob/14.0.0/docs/source/changelog.md

This commit was automatically generated using update-python-libraries.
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
