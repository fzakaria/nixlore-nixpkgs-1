From: "Ameya Shenoy" <shenoy.ameya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-init: 24.2 -> 24.3
Date: Thu, 21 Nov 2024 07:21:17 +0000
Message-ID: <357780.patch.e943f0661dfa@nixpkgs.nixlore.dev>
In-Reply-To: <357780@nixpkgs.nixlore.dev>
References: <357780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357780/commits/e943f0661dfa490405df5b81884f376c132e26b1
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ameya Shenoy <shenoy.ameya@gmail.com>
---
 pkgs/tools/virtualization/cloud-init/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
index 6dcc40973711..35f2feba974c 100644
--- a/pkgs/tools/virtualization/cloud-init/default.nix
+++ b/pkgs/tools/virtualization/cloud-init/default.nix
@@ -16,7 +16,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cloud-init";
-  version = "24.2";
+  version = "24.3";
   pyproject = true;
 
   namePrefix = "";
@@ -25,7 +25,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "canonical";
     repo = "cloud-init";
     rev = "refs/tags/${version}";
-    hash = "sha256-BhTcOeSKZ1XRIx+xJQkqkSw9M8ilr+BRKXDy5MUXB6E=";
+    hash = "sha256-NQwZ9Y/lEJ9woijt9ycuDwLXo0fX0Y7zevZ5hLFSEfg=";
   };
 
   patches = [
