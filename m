From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] todoist: 8.10.1 -> 8.11.2
Date: Mon, 04 Dec 2023 03:22:11 +0000
Message-ID: <271969.patch.6df7170f443f@nixpkgs.nixlore.dev>
In-Reply-To: <271969@nixpkgs.nixlore.dev>
References: <271969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271969/commits/6df7170f443fba456f32cc7d2b3ca3e4bce3a698
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/todoist-electron/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
index c0ef1d020b5f..b713d91a0c50 100644
--- a/pkgs/applications/misc/todoist-electron/default.nix
+++ b/pkgs/applications/misc/todoist-electron/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, appimageTools, fetchurl, asar }: let
   pname = "todoist-electron";
-  version = "8.10.1";
+  version = "8.11.2";
 
   src = {
     x86_64-linux = fetchurl {
@@ -9,7 +9,7 @@
     };
     aarch64-linux = fetchurl {
       url = "https://electron-dl.todoist.com/linux/Todoist-linux-arm64-${version}.AppImage";
-      hash = "sha256-Yp4wfibymHLGlaPDzu2rhSXxanwdXoNpF/d6+S0r+1U=";
+      hash = "sha256-+zHCouf4sKPotoj9d3nqRjVV1AZNTHlCfpi+VawR3UQ=";
     };
   }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
 
