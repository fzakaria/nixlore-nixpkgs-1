From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libchewing: format .override set pattern
Date: Sat, 25 May 2024 09:07:07 +0000
Message-ID: <314538.patch.e3b4dd81b174@nixpkgs.nixlore.dev>
In-Reply-To: <314538@nixpkgs.nixlore.dev>
References: <314538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314538/commits/e3b4dd81b174bc891be7b9ef6a32a51c060dc5b2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchewing/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index fc86406e4891..416013bab2f6 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, sqlite, cmake }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  sqlite,
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libchewing";
