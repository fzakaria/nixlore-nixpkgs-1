From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclip: 1.8.10 -> 1.9.0
Date: Thu, 13 Jun 2024 01:37:37 +0000
Message-ID: <319434.patch.15b78c32bf22@nixpkgs.nixlore.dev>
In-Reply-To: <319434@nixpkgs.nixlore.dev>
References: <319434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319434/commits/15b78c32bf2258a9f09b1e92ef6fd20a19c0b4ba
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yurijmikhalevich/rclip/releases/tag/v1.9.0
Diff: https://github.com/yurijmikhalevich/rclip/compare/refs/tags/v1.8.10...v1.9.0
---
 pkgs/by-name/rc/rclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index ed611edfda90..2d4cf0c975aa 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -4,14 +4,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "rclip";
-  version = "1.8.10";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yurijmikhalevich";
     repo = "rclip";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wjwi6GBblv8Z3SA1bMrtPz3KVF8Zw5595Hqyp8FPgcg=";
+    hash = "sha256-q6z/JEIPnVnaHx9x53f9KyCKt7nZRxQGPeVTT1SqxkU=";
   };
 
   nativeBuildInputs = with python3Packages; [
