From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclip: fix build
Date: Sat, 04 Jan 2025 03:38:54 +0000
Message-ID: <370792.patch.1f2553f6caf0@nixpkgs.nixlore.dev>
In-Reply-To: <370792@nixpkgs.nixlore.dev>
References: <370792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370792/commits/1f2553f6caf0c0792f4a9b23f233a8702e9fb8d0
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index df91b877f63c..79158113b421 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "numpy"
     "pillow"
     "rawpy"
     "torch"
