From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] clanlib: 4.1.0 -> 4.2.0
Date: Sat, 23 Nov 2024 10:44:38 +0000
Message-ID: <358388.patch.ddf916f78b98@nixpkgs.nixlore.dev>
In-Reply-To: <358388@nixpkgs.nixlore.dev>
References: <358388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358388/commits/ddf916f78b98ed0785a1a2f46f5255b3246de059
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4e49326e724949b9678eb467d623ee503260b78)
---
 pkgs/by-name/cl/clanlib/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index 7ad09a7458ec..d3053408815a 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -12,18 +12,19 @@
   fontconfig,
   alsa-lib,
   libXrender,
+  libXinerama,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clanlib";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     repo = "ClanLib";
     owner = "sphair";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-SVsLWcTP+PCIGDWLkadMpJPj4coLK9dJrW4sc2+HotE=";
+    hash = "sha256-sRHRkT8NiKVfa9YgP6DYV9WzCZoH7f0phHpoYMnCk98=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     alsa-lib
     libXrender
+    libXinerama
   ];
 
   passthru.updateScript = nix-update-script { };
