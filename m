From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hyfetch: reformat with nixfmt-rfc-style
Date: Wed, 23 Oct 2024 22:05:19 +0000
Message-ID: <350800.patch.5429f7f841ec@nixpkgs.nixlore.dev>
In-Reply-To: <350800@nixpkgs.nixlore.dev>
References: <350800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350800/commits/5429f7f841ec70238ff89dc6856f29ec2d650010
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index c83bf1d697c2..0c1cfe85c27a 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -1,8 +1,8 @@
-{ lib
-, fetchFromGitHub
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  python3,
 }:
-
 python3.pkgs.buildPythonApplication rec {
   pname = "hyfetch";
   version = "1.99.0";
@@ -44,5 +44,3 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [ yisuidenghua ];
   };
 }
-
-
