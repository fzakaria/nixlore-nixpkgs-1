From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update package.nix
Date: Sat, 09 Nov 2024 07:44:11 +0000
Message-ID: <354700.patch.6d6bdeedb9bb@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/6d6bdeedb9bb6ecce5e8681d3f97f214d0cfbe6a
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apply nixfmt
---
 pkgs/by-name/dw/dwlmsg/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dw/dwlmsg/package.nix b/pkgs/by-name/dw/dwlmsg/package.nix
index 4ee50e2026e4..c5e91d7bbb4a 100644
--- a/pkgs/by-name/dw/dwlmsg/package.nix
+++ b/pkgs/by-name/dw/dwlmsg/package.nix
@@ -21,20 +21,18 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      wayland
-    ];
+  buildInputs = [
+    wayland
+  ];
 
   outputs = [
     "out"
   ];
 
-  makeFlags =
-    [
-      "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
-      "PREFIX=$(out)"
-    ];
+  makeFlags = [
+    "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
+    "PREFIX=$(out)"
+  ];
 
   strictDeps = true;
 
