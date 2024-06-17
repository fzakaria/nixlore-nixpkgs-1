From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] eask: reformat with nixfmt-rfc-style
Date: Mon, 17 Jun 2024 22:03:52 +0000
Message-ID: <320621.patch.428cd145eb58@nixpkgs.nixlore.dev>
In-Reply-To: <320621@nixpkgs.nixlore.dev>
References: <320621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320621/commits/428cd145eb5849c338238a0b0d15f27f7f26b01d
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eask/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/eask/package.nix b/pkgs/by-name/ea/eask/package.nix
index 4c1e10d473a2..43bce20ba73c 100644
--- a/pkgs/by-name/ea/eask/package.nix
+++ b/pkgs/by-name/ea/eask/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
 }:
 
 buildNpmPackage rec {
