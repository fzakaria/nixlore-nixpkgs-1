From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi-full: 22 -> 23.1
Date: Wed, 12 Jun 2024 23:06:19 +0000
Message-ID: <319410.patch.bfa2fada96c8@nixpkgs.nixlore.dev>
In-Reply-To: <319410@nixpkgs.nixlore.dev>
References: <319410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319410/commits/bfa2fada96c8e747958cf5e9de6fb0a5845b5731
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 4514280f7757..476779861ab1 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -44,7 +44,7 @@ let
 in
 buildPythonApplication rec {
   pname = "mkosi";
-  version = "22";
+  version = "23.1";
   format = "pyproject";
 
   outputs = [ "out" "man" ];
@@ -52,8 +52,8 @@ buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "mkosi";
-    rev = "v${version}";
-    hash = "sha256-Zom1GlyhqgpTKfjcBOUEJMlubSn+TQsk97js1/UfDHY=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cX7rVz8z4q/wjQDSvT1a2MYN4GRW5Q/e5U/+FxS81TA=";
   };
 
   # Fix ctypes finding library
