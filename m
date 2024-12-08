From: "shobu" <shobu13@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] format: pkgs/by-name/hy/hyprland-workspaces/package.nix
Date: Sun, 08 Dec 2024 22:54:16 +0000
Message-ID: <363391.patch.91ff5a82f4cb@nixpkgs.nixlore.dev>
In-Reply-To: <363391@nixpkgs.nixlore.dev>
References: <363391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363391/commits/91ff5a82f4cb446c56a21393a09c32e475f3feef
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-workspaces/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-workspaces/package.nix b/pkgs/by-name/hy/hyprland-workspaces/package.nix
index 609e3d2a314b..7bfb2ee0611c 100644
--- a/pkgs/by-name/hy/hyprland-workspaces/package.nix
+++ b/pkgs/by-name/hy/hyprland-workspaces/package.nix
@@ -1,7 +1,7 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-,
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage rec {
