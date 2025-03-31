From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.mousepad: 0.6.4 -> 0.6.5
Date: Mon, 31 Mar 2025 23:36:06 +0000
Message-ID: <395038.patch.7e7d8d2f680f@nixpkgs.nixlore.dev>
In-Reply-To: <395038@nixpkgs.nixlore.dev>
References: <395038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395038/commits/7e7d8d2f680fbce2888864a970884742abfe444a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/mousepad/-/compare/mousepad-0.6.4...mousepad-0.6.5
---
 pkgs/desktops/xfce/applications/mousepad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/mousepad/default.nix b/pkgs/desktops/xfce/applications/mousepad/default.nix
index 98dc771ded7a..1096a50e2bf9 100644
--- a/pkgs/desktops/xfce/applications/mousepad/default.nix
+++ b/pkgs/desktops/xfce/applications/mousepad/default.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mousepad";
-  version = "0.6.4";
+  version = "0.6.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "mousepad";
     tag = "mousepad-${finalAttrs.version}";
-    hash = "sha256-6ddPma6B4hNgtILavJFz/wtSzLViABkluZ5BTXpbcEE=";
+    hash = "sha256-5ywpQY4KUnjFCLSAXQo3huzZf94YHK9SLmkkNtfx4Ho=";
   };
 
   nativeBuildInputs = [
