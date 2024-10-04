From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/30] guile-opengl: refactor
Date: Fri, 04 Oct 2024 16:38:33 +0000
Message-ID: <346464.patch.78d6d421fcff@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/78d6d421fcff932d3e035ba42f0b91a619d9b26d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-opengl/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gu/guile-opengl/package.nix b/pkgs/by-name/gu/guile-opengl/package.nix
index efbb23cf71f5..f0ffc6586346 100644
--- a/pkgs/by-name/gu/guile-opengl/package.nix
+++ b/pkgs/by-name/gu/guile-opengl/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchurl
-, guile
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchurl,
+  guile,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
