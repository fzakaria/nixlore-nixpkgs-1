From: "palumbou" <palumbo.u+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] catppuccin-plymouth: fix formatting using nixpkgs-fmt and statix
Date: Sun, 25 May 2025 10:00:28 +0000
Message-ID: <410753.patch.f8356eef665a@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/f8356eef665a22ce29d08edb4a6d281011f19940
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 203e62674242242dca4c1504f5cbc10d1edc904d)
---
 pkgs/by-name/ca/catppuccin-plymouth/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
index 1cfd20d9dcbe..77b52ef5970d 100644
--- a/pkgs/by-name/ca/catppuccin-plymouth/package.nix
+++ b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
@@ -1,9 +1,9 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  variant ? "macchiato",
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, unstableGitUpdater
+, variant ? "macchiato"
+,
 }:
 
 let
