From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] karlender: nixfmt
Date: Tue, 05 Nov 2024 10:48:04 +0000
Message-ID: <353793.patch.dda8654cbd41@nixpkgs.nixlore.dev>
In-Reply-To: <353793@nixpkgs.nixlore.dev>
References: <353793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353793/commits/dda8654cbd41249abbef64a00ed091b365969569
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlender/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ka/karlender/package.nix b/pkgs/by-name/ka/karlender/package.nix
index db3e5c6876d9..e25507ec8f5c 100644
--- a/pkgs/by-name/ka/karlender/package.nix
+++ b/pkgs/by-name/ka/karlender/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, rustPlatform
-, fetchFromGitLab
-, pkg-config
-, gtk4
-, libadwaita
-, wrapGAppsHook4
-, glib
-, tzdata
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  gtk4,
+  libadwaita,
+  wrapGAppsHook4,
+  glib,
+  tzdata,
 }:
 
 rustPlatform.buildRustPackage rec {
