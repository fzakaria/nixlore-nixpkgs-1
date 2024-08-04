From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] antora: reformat with nixfmt
Date: Sun, 04 Aug 2024 22:01:27 +0000
Message-ID: <332341.patch.efc3298775da@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341/commits/efc3298775da2b9c6c26c729b6c8217a24460477
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/332341
---
 pkgs/by-name/an/antora/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index afd694d4d7de..ffb304b9dc6f 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -1,4 +1,8 @@
-{ lib, buildNpmPackage, fetchFromGitLab }:
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitLab,
+}:
 
 buildNpmPackage rec {
   pname = "antora";
