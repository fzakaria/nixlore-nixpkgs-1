From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] libtheora: add validatePkgConfig hook
Date: Sat, 10 Aug 2024 22:36:20 +0000
Message-ID: <333784.patch.5e48c4378570@nixpkgs.nixlore.dev>
In-Reply-To: <333784@nixpkgs.nixlore.dev>
References: <333784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333784/commits/5e48c4378570b4783b975fa6cb80a87ecf702159
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtheora/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libtheora/package.nix b/pkgs/by-name/li/libtheora/package.nix
index 558797655249..df49f3988c01 100644
--- a/pkgs/by-name/li/libtheora/package.nix
+++ b/pkgs/by-name/li/libtheora/package.nix
@@ -8,6 +8,7 @@
   libvorbis,
   pkg-config,
   testers,
+  validatePkgConfig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    validatePkgConfig
   ];
 
   propagatedBuildInputs = [
