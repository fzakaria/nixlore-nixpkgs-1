From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.moderngl-window: 3.1.0 -> 3.1.1
Date: Sun, 19 Jan 2025 10:21:32 +0000
Message-ID: <375004.patch.18a5c3dfd49e@nixpkgs.nixlore.dev>
In-Reply-To: <375004@nixpkgs.nixlore.dev>
References: <375004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375004/commits/18a5c3dfd49ed1bcc81cc79b0ad8f8f09f41c634
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moderngl/moderngl_window/compare/refs/tags/3.1.0...3.1.1

Changelog: https://github.com/moderngl/moderngl-window/blob/3.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/moderngl-window/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl-window/default.nix b/pkgs/development/python-modules/moderngl-window/default.nix
index f87fed067d73..5ab5711dc8e3 100644
--- a/pkgs/development/python-modules/moderngl-window/default.nix
+++ b/pkgs/development/python-modules/moderngl-window/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "moderngl-window";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moderngl";
     repo = "moderngl_window";
     tag = version;
-    hash = "sha256-oXUdYTvpvaML1YsqK7HudQV/RvUx6N0K/xYuiNp8uos=";
+    hash = "sha256-pElSwzNbZlZT8imK1UsLy2TyvS8TEM7hsVqLxEK1tbg=";
   };
 
   build-system = [
