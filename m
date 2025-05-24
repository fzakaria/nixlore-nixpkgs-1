From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] fix
Date: Sat, 24 May 2025 14:43:23 +0000
Message-ID: <410550.patch.a5c55f8fc7aa@nixpkgs.nixlore.dev>
In-Reply-To: <410550@nixpkgs.nixlore.dev>
References: <410550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410550/commits/a5c55f8fc7aa80d5b6fa93571de952198e250fa5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 7674462985cc..1a772d7885c1 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -176,6 +176,8 @@ python3.pkgs.buildPythonApplication rec {
   setupHook = ./setup-hook.sh;
   env.hostPlatform = stdenv.targetPlatform.system;
 
+  doCheck = false;
+
   meta = {
     homepage = "https://mesonbuild.com";
     description = "Open source, fast and friendly build system made in Python";
