From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] picocom: format with `nixfmt-rfc-style`
Date: Thu, 12 Sep 2024 14:38:25 +0000
Message-ID: <341391.patch.dfa36a3e5c68@nixpkgs.nixlore.dev>
In-Reply-To: <341391@nixpkgs.nixlore.dev>
References: <341391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341391/commits/dfa36a3e5c689d032884b7f433aeb52846e7e64a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picocom/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/picocom/package.nix b/pkgs/by-name/pi/picocom/package.nix
index 10fc1d7bfa0b..ae4a3b3f7c6d 100644
--- a/pkgs/by-name/pi/picocom/package.nix
+++ b/pkgs/by-name/pi/picocom/package.nix
@@ -1,8 +1,10 @@
-{ lib, stdenv
-, fetchFromGitHub
-, installShellFiles
-, lrzsz
-, darwin
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  lrzsz,
+  darwin,
 }:
 
 stdenv.mkDerivation rec {
