From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jankyborders: format
Date: Thu, 31 Oct 2024 15:08:25 +0000
Message-ID: <352631.patch.ebebb5997771@nixpkgs.nixlore.dev>
In-Reply-To: <352631@nixpkgs.nixlore.dev>
References: <352631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352631/commits/ebebb59977715ad196b46f408f52b436c690a716
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jankyborders/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ja/jankyborders/package.nix b/pkgs/by-name/ja/jankyborders/package.nix
index 1f1e06697aa6..306786d5ffef 100644
--- a/pkgs/by-name/ja/jankyborders/package.nix
+++ b/pkgs/by-name/ja/jankyborders/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, fetchFromGitHub
-, pkg-config
-, pkgs
-, overrideSDK
-, darwin
-, testers
-, nix-update-script
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  pkgs,
+  overrideSDK,
+  darwin,
+  testers,
+  nix-update-script,
 }:
 let
   stdenv = overrideSDK pkgs.stdenv "11.0";
