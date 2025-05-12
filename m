From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pot: 3.0.6 -> 3.0.7
Date: Mon, 12 May 2025 01:00:08 +0000
Message-ID: <406312.patch.69033de16761@nixpkgs.nixlore.dev>
In-Reply-To: <406312@nixpkgs.nixlore.dev>
References: <406312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406312/commits/69033de167613123bf19417b8251cdcd38c72743
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pot-app/pot-desktop/compare/refs/tags/3.0.6...refs/tags/3.0.7
---
 pkgs/by-name/po/pot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
index f7eeb8c9f9c6..bf23b4401ef9 100644
--- a/pkgs/by-name/po/pot/package.nix
+++ b/pkgs/by-name/po/pot/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pot";
-  version = "3.0.6";
+  version = "3.0.7";
 
   src = fetchFromGitHub {
     owner = "pot-app";
     repo = "pot-desktop";
     tag = finalAttrs.version;
-    hash = "sha256-PUXZT1kiInM/CXUoRko/5qlrRurGpQ4ym5YMTgFwuxE=";
+    hash = "sha256-0Q1hf1AGAZv6jt05tV3F6++lzLpddvjhiykIhV40cPs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src-tauri";
