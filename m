From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waybar-mpris: format
Date: Tue, 22 Oct 2024 14:47:03 +0000
Message-ID: <350499.patch.ae2cd8daea12@nixpkgs.nixlore.dev>
In-Reply-To: <350499@nixpkgs.nixlore.dev>
References: <350499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350499/commits/ae2cd8daea12a790f2465b842d1a726a61be643b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waybar-mpris/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/waybar-mpris/package.nix b/pkgs/by-name/wa/waybar-mpris/package.nix
index adbe513b9b44..4bb17ca0a58e 100644
--- a/pkgs/by-name/wa/waybar-mpris/package.nix
+++ b/pkgs/by-name/wa/waybar-mpris/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, fetchgit
-, buildGoModule
-, unstableGitUpdater
+{
+  lib,
+  fetchgit,
+  buildGoModule,
+  unstableGitUpdater,
 }:
 
 buildGoModule {
