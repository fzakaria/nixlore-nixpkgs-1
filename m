From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclip: 1.11.0 -> 2.0.3
Date: Mon, 24 Feb 2025 04:15:35 +0000
Message-ID: <384677.patch.47505710d061@nixpkgs.nixlore.dev>
In-Reply-To: <384677@nixpkgs.nixlore.dev>
References: <384677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384677/commits/47505710d061fc345f8acd7fea53862c7a737ea6
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yurijmikhalevich/rclip/compare/refs/tags/v1.11.0...v2.0.3

Changelog: https://github.com/yurijmikhalevich/rclip/releases/tag/v2.0.3
---
 pkgs/by-name/rc/rclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index 79158113b421..bc300e99d7e8 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "rclip";
-  version = "1.11.0";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yurijmikhalevich";
     repo = "rclip";
     tag = "v${version}";
-    hash = "sha256-bu9kz0CCq78lp+d2uPoApzZnVybwyWD/fwgnXYG52dk=";
+    hash = "sha256-su4obAafWQC2XfJi31AN1zuZe+9QtCdF4F3WbtusVRQ=";
   };
 
   build-system = with python3Packages; [
