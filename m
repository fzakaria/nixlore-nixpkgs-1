From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] itsycal: rfc format
Date: Fri, 12 Jul 2024 18:53:27 +0000
Message-ID: <326625.patch.df23dfec48be@nixpkgs.nixlore.dev>
In-Reply-To: <326625@nixpkgs.nixlore.dev>
References: <326625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326625/commits/df23dfec48beaeee6ec0d5b651f3296fcef6b8ad
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b3eca589935ddef7b95b76e8380b62246616f75)
---
 pkgs/by-name/it/itsycal/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
index 6ad1b377459f..533b490f84bf 100644
--- a/pkgs/by-name/it/itsycal/package.nix
+++ b/pkgs/by-name/it/itsycal/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, fetchzip
-, stdenvNoCC
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
