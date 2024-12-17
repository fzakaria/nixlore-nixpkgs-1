From: "Nevil Seong" <nevil.seong@buzzvil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unison-fsmonitor: fmt
Date: Tue, 17 Dec 2024 21:53:30 +0000
Message-ID: <366013.patch.0f7fcb940943@nixpkgs.nixlore.dev>
In-Reply-To: <366013@nixpkgs.nixlore.dev>
References: <366013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366013/commits/0f7fcb940943d8cfd4f15bf8f3e48aacf94594df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1fb1e7007354afec3040651d210e8ba2ca81eccf)
---
 pkgs/by-name/un/unison-fsmonitor/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unison-fsmonitor/package.nix b/pkgs/by-name/un/unison-fsmonitor/package.nix
index e06991bad84a..c52fe1e6aad6 100644
--- a/pkgs/by-name/un/unison-fsmonitor/package.nix
+++ b/pkgs/by-name/un/unison-fsmonitor/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, darwin
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
