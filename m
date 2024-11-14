From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fx-cast-bridge: nixfmt
Date: Thu, 14 Nov 2024 19:48:58 +0000
Message-ID: <355984.patch.a77f9b22ad13@nixpkgs.nixlore.dev>
In-Reply-To: <355984@nixpkgs.nixlore.dev>
References: <355984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355984/commits/a77f9b22ad139d3ddbe07627730353f5bbd1ece6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5bab48a3a4b9626fa2291c340a15331bfa7dcd6)
---
 pkgs/by-name/fx/fx-cast-bridge/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fx/fx-cast-bridge/package.nix b/pkgs/by-name/fx/fx-cast-bridge/package.nix
index 8ea1c785b01b..a915cdd360fe 100644
--- a/pkgs/by-name/fx/fx-cast-bridge/package.nix
+++ b/pkgs/by-name/fx/fx-cast-bridge/package.nix
@@ -1,4 +1,11 @@
-{ lib, buildNpmPackage, fetchFromGitHub, avahi-compat, nodejs_18, python3 }:
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  avahi-compat,
+  nodejs_18,
+  python3,
+}:
 
 buildNpmPackage rec {
   pname = "fx-cast-bridge";
