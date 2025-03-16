From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid-helper: fix Namespace Adw
Date: Sun, 16 Mar 2025 21:11:19 +0000
Message-ID: <390496.patch.2a178d6eeb71@nixpkgs.nixlore.dev>
In-Reply-To: <390496@nixpkgs.nixlore.dev>
References: <390496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390496/commits/2a178d6eeb71591a72fa674852d3e95ddeacae19
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 57e8a0d3eabe..6f7e609321a3 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -16,6 +16,7 @@
   dbus,
   systemd,
   bash,
+  gobject-introspection,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -53,6 +54,7 @@ python3Packages.buildPythonApplication rec {
     pkg-config
     wrapGAppsHook4
     desktop-file-utils
+    gobject-introspection
   ];
 
   buildInputs = [
