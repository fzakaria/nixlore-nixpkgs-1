From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] nemo-preview: 6.8.1 -> 6.8.2
Date: Sat, 12 Dec 2026 15:42:08 +0000
Message-ID: <601406.patch.ac10e5822047@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/ac10e5822047e8c6090b557510fac93d57a085d4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo-extensions/compare/6.8.1...6.8.2
---
 pkgs/by-name/ne/nemo-preview/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
index 8bdd70d41fdc..ccc7226eb47b 100644
--- a/pkgs/by-name/ne/nemo-preview/package.nix
+++ b/pkgs/by-name/ne/nemo-preview/package.nix
@@ -14,6 +14,7 @@
   webkitgtk_4_1,
   clutter-gtk,
   clutter-gst,
+  libxrandr,
   wrapGAppsHook3,
   nemo,
   xreader,
@@ -21,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo-preview";
-  version = "6.8.1";
+  version = "6.8.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
     tag = finalAttrs.version;
-    hash = "sha256-IDhgOwO4gCC/Wfi++qac7XDFW1qFdHvhOIWXraGojWg=";
+    hash = "sha256-CZwBv+YaYnGZU9uvyOQsXUuoW+D/KQjbLTPBh29b5UQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nemo-preview";
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_4_1
     clutter-gtk
     clutter-gst
+    libxrandr
     nemo
     xreader
   ];
