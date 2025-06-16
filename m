From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_antonio-font:_stdenv_=E2=86=92_stdenvNoCC?=
Date: Mon, 16 Jun 2025 07:42:30 +0000
Message-ID: <417159.patch.0ae7439ac7da@nixpkgs.nixlore.dev>
In-Reply-To: <417159@nixpkgs.nixlore.dev>
References: <417159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417159/commits/0ae7439ac7da1b21820a13f8550c22dcfc15e2a0
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops
---
 pkgs/by-name/an/antonio-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antonio-font/package.nix b/pkgs/by-name/an/antonio-font/package.nix
index d9ff06682f2b..1c15c06105ab 100644
--- a/pkgs/by-name/an/antonio-font/package.nix
+++ b/pkgs/by-name/an/antonio-font/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "antonio";
   version = "0-unstable-2013-11-21";
 
