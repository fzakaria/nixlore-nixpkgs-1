From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cynthion: 0.1.7 -> 0.1.8
Date: Mon, 09 Dec 2024 17:34:08 +0000
Message-ID: <363652.patch.af67084ffee9@nixpkgs.nixlore.dev>
In-Reply-To: <363652@nixpkgs.nixlore.dev>
References: <363652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363652/commits/af67084ffee9cdf063596d25386033fbb59f9c34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cynthion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
index a3a4d9dde001..53df6a47a08d 100644
--- a/pkgs/development/python-modules/cynthion/default.nix
+++ b/pkgs/development/python-modules/cynthion/default.nix
@@ -28,15 +28,15 @@
 }:
 buildPythonPackage rec {
   pname = "cynthion";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
     repo = "cynthion";
-    rev = "refs/tags/${version}";
-    hash = "sha256-2nVfODAg4t5hoSKUEP4IN23R+JGe3lw/rpfjW/UIsYw=";
+    tag = version;
+    hash = "sha256-twkCv47Goob2cO7FeHegvab3asf8fqbY9qg97Vw4ZCo=";
   };
 
   sourceRoot = "${src.name}/cynthion/python";
