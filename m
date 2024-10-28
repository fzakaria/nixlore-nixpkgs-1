From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] amdgpu-top: nixfmt
Date: Mon, 28 Oct 2024 08:51:24 +0000
Message-ID: <351840.patch.baaec20a8bb1@nixpkgs.nixlore.dev>
In-Reply-To: <351840@nixpkgs.nixlore.dev>
References: <351840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351840/commits/baaec20a8bb1afc99bb969afea6b32e8438627a7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdgpu_top/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 5e69c03248c8..481e83bf67cd 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -1,15 +1,16 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, libdrm
-, libX11
-, libGL
-, wayland
-, wayland-protocols
-, libxkbcommon
-, libXrandr
-, libXi
-, libXcursor
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  libdrm,
+  libX11,
+  libGL,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  libXrandr,
+  libXi,
+  libXcursor,
 }:
 
 rustPlatform.buildRustPackage rec {
