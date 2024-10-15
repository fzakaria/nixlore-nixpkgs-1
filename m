From: "j.r" <j.r@jugendhacker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotosocial: run nixfmt
Date: Tue, 15 Oct 2024 11:05:57 +0000
Message-ID: <348762.patch.5da8c6df9c04@nixpkgs.nixlore.dev>
In-Reply-To: <348762@nixpkgs.nixlore.dev>
References: <348762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348762/commits/5da8c6df9c044ae8216c58b259acd8c94e9b5f69
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotosocial/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
index 0317a7896a87..ef7646e9dd4a 100644
--- a/pkgs/servers/gotosocial/default.nix
+++ b/pkgs/servers/gotosocial/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, fetchurl
-, fetchFromGitHub
-, buildGoModule
-, nixosTests
+{
+  lib,
+  fetchurl,
+  fetchFromGitHub,
+  buildGoModule,
+  nixosTests,
 }:
 let
   owner = "superseriousbusiness";
