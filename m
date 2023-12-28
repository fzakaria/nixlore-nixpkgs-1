From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] esphome: 2023.11.6 -> 2023.12.5
Date: Thu, 28 Dec 2023 23:41:05 +0000
Message-ID: <277437.patch.ff120147585d@nixpkgs.nixlore.dev>
In-Reply-To: <277437@nixpkgs.nixlore.dev>
References: <277437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277437/commits/ff120147585d81d5b400b45af740ffc4b3f2f0e9
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/esphome/releases/tag/2023.12.0
https://github.com/esphome/esphome/releases/tag/2023.12.1
https://github.com/esphome/esphome/releases/tag/2023.12.2
https://github.com/esphome/esphome/releases/tag/2023.12.3
https://github.com/esphome/esphome/releases/tag/2023.12.4
https://github.com/esphome/esphome/releases/tag/2023.12.5
(cherry picked from commit 8cd60f251eba14ef68b28d7a3fde3dd3d0d23a56)
---
 pkgs/tools/misc/esphome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index 6e8c3a91e278..489250776213 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -16,14 +16,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "esphome";
-  version = "2023.11.6";
+  version = "2023.12.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-9LqZlhCt+7p6tnSHFhbnUzkEOJQDsg/Pd/hgd/Il0ZQ=";
+    hash = "sha256-ajpYwquVyznIngZKcWxI9Pyiqf4VYcWtGFRZSpi6+3I=";
   };
 
   nativeBuildInputs = with python.pkgs; [
