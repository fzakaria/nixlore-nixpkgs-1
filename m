From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] presenter: format
Date: Sun, 06 Oct 2024 20:10:27 +0000
Message-ID: <346937.patch.40922b27926c@nixpkgs.nixlore.dev>
In-Reply-To: <346937@nixpkgs.nixlore.dev>
References: <346937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346937/commits/40922b27926cedda0bc4d63a1b278e32fae329af
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/presenterm/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
index 1ee721828e19..4242ec7f245a 100644
--- a/pkgs/by-name/pr/presenterm/package.nix
+++ b/pkgs/by-name/pr/presenterm/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, libsixel
-, stdenv
-, nix-update-script
-, testers
-, presenterm
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  libsixel,
+  stdenv,
+  nix-update-script,
+  testers,
+  presenterm,
 }:
 
 rustPlatform.buildRustPackage rec {
