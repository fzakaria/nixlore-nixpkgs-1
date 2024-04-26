From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] Update pkgs/by-name/te/package.nix
Date: Fri, 26 Apr 2024 21:48:51 +0000
Message-ID: <307074.patch.7bcdaf943cd7@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/7bcdaf943cd7139964d5a0ea00ec26bd68f30487
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix function arguments.

Co-authored-by: xzfc <5121426+xzfc@users.noreply.github.com>
---
 pkgs/by-name/te/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/package.nix b/pkgs/by-name/te/package.nix
index 9269409e9621..858bdb926e63 100644
--- a/pkgs/by-name/te/package.nix
+++ b/pkgs/by-name/te/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv,  pkgs ? import <nixpkgs> {} }:
+{ lib, stdenv, fetchFromGithub }:
 
 pkgs.stdenv.mkDerivation {
   pname = "temp-throttle";
