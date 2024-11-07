From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bruteforce-luks: format using nixfmt
Date: Thu, 07 Nov 2024 17:54:22 +0000
Message-ID: <354284.patch.7979a96a21bb@nixpkgs.nixlore.dev>
In-Reply-To: <354284@nixpkgs.nixlore.dev>
References: <354284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354284/commits/7979a96a21bb8bf4c69df0bd2e7764f176a04c15
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bruteforce-luks/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/bruteforce-luks/default.nix b/pkgs/tools/security/bruteforce-luks/default.nix
index 56f827a09a4a..2a8b4b594b0d 100644
--- a/pkgs/tools/security/bruteforce-luks/default.nix
+++ b/pkgs/tools/security/bruteforce-luks/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, cryptsetup }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  cryptsetup,
+}:
 
 stdenv.mkDerivation rec {
   pname = "bruteforce-luks";
