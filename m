From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xivlauncher-rb: Additional newline to reduce future diff sizes
Date: Sat, 30 Mar 2024 20:05:06 +0000
Message-ID: <300317.patch.f962d3875f9e@nixpkgs.nixlore.dev>
In-Reply-To: <300317@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317/commits/f962d3875f9e84b9394a08a5466ccd67015c1d25
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ash <ash@sorrel.sh>
---
 pkgs/by-name/xi/xivlauncher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index c695f60aa028..251d313456ed 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -1,7 +1,8 @@
 { lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
 , copyDesktopItems, makeDesktopItem, makeWrapper
 , useSteamRun ? true
-, useRbPatchedLauncher ? false }:
+, useRbPatchedLauncher ? false
+}:
 
 let
   goatcorp = {
