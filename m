From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! dmodman: init at 0.2.3
Date: Sat, 11 Nov 2023 17:57:25 +0000
Message-ID: <266887.patch.b2711b234ad0@nixpkgs.nixlore.dev>
In-Reply-To: <266887@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887/commits/b2711b234ad0ac277664c11be8a2a3988be91a6e
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmodman/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
index fec3e504ac2f..6d969695ea23 100644
--- a/pkgs/by-name/dm/dmodman/package.nix
+++ b/pkgs/by-name/dm/dmodman/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, fetchFromGitHub
-, fetchpatch
-, openssl
-, pkg-config
-, rustPlatform
-, nxmUrlHandler ? true
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  nxmUrlHandler ? true,
 }:
 
 rustPlatform.buildRustPackage rec {
