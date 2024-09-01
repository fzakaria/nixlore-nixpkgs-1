From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.raylib-python-cffi: 5.0.0.2 -> 5.0.0.3
Date: Sun, 01 Sep 2024 00:09:12 +0000
Message-ID: <338699.patch.4fd2357f088c@nixpkgs.nixlore.dev>
In-Reply-To: <338699@nixpkgs.nixlore.dev>
References: <338699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338699/commits/4fd2357f088c7683f3672363cf070001eb2eded1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/raylib-python-cffi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
index f1d46c1822d1..386dafa78dac 100644
--- a/pkgs/development/python-modules/raylib-python-cffi/default.nix
+++ b/pkgs/development/python-modules/raylib-python-cffi/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "raylib-python-cffi";
-  version = "5.0.0.2";
+  version = "5.0.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "electronstudio";
     repo = "raylib-python-cffi";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DlnZRJZ0ZnkLii09grA/lGsJHPUYrbaJ55BVWJ8JzfM=";
+    hash = "sha256-R/w39zYkoOF5JqHDyqVIdON9yXFo2PeosyEQZOd4aYo=";
   };
 
   build-system = [ setuptools ];
