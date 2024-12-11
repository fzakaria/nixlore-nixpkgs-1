From: "Darryl Magadzika" <135046711+Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtscrcpy: 3.0.0 -> 3.0.1 (#363525)
Date: Wed, 11 Dec 2024 02:44:04 +0000
Message-ID: <364097.patch.5395b03f353c@nixpkgs.nixlore.dev>
In-Reply-To: <364097@nixpkgs.nixlore.dev>
References: <364097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364097/commits/5395b03f353c4c95c91df67ee305c2330aaf25b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7243daf549a0b69bd0f11a43401cadd86b4f2ef0)
---
 pkgs/by-name/qt/qtscrcpy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qt/qtscrcpy/package.nix b/pkgs/by-name/qt/qtscrcpy/package.nix
index 320ef507d44a..fbaedaaded51 100644
--- a/pkgs/by-name/qt/qtscrcpy/package.nix
+++ b/pkgs/by-name/qt/qtscrcpy/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation rec {
   pname = "qtscrcpy";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src =
     (fetchFromGitHub {
       owner = "barry-ran";
       repo = "QtScrcpy";
-      rev = "refs/tags/v${version}";
-      hash = "sha256-RW+7aHcxFEO4H9SVKfAfuwY0IXwThxM29oVS5zhWbpY=";
+      tag = "v${version}";
+      hash = "sha256-uAWVPmULT2aK+XVZ8eAjCbP8TgDlBDTEvKs25yZktCI=";
       fetchSubmodules = true;
     }).overrideAttrs
       (_: {
