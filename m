From: "palumbou" <palumbo.u+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] catppuccin-plymouth: fix formatting using nixpkgs-fmt and statix
Date: Fri, 23 May 2025 03:21:05 +0000
Message-ID: <410015.patch.f8356eef665a@nixpkgs.nixlore.dev>
In-Reply-To: <410015@nixpkgs.nixlore.dev>
References: <410015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410015/commits/f8356eef665a22ce29d08edb4a6d281011f19940
X-GitHub-Login: nixpkgs-ci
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
