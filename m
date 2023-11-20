From: "dettlaff" <dettlaff@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] secure-delete: remove fetchFromGitHub
Date: Mon, 20 Nov 2023 19:03:32 +0000
Message-ID: <268796.patch.53538a6efab8@nixpkgs.nixlore.dev>
In-Reply-To: <268796@nixpkgs.nixlore.dev>
References: <268796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268796/commits/53538a6efab80682cb8c7eeed6897bfed8274a33
X-GitHub-Login: xdettlaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/se/secure-delete/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secure-delete/package.nix b/pkgs/by-name/se/secure-delete/package.nix
index f489ede0f97f..682af34ff132 100644
--- a/pkgs/by-name/se/secure-delete/package.nix
+++ b/pkgs/by-name/se/secure-delete/package.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFromGitHub, fetchurl, lib }:
+{ lib, stdenv, fetchurl}:
+
 stdenv.mkDerivation rec {
   pname = "secure-delete";
   version = "3.1";
