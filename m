From: "Luna Spirito" <guardspirit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 10 Jul 2025 18:08:46 +0000
Message-ID: <424117.patch.ef8d81be0469@nixpkgs.nixlore.dev>
In-Reply-To: <424117@nixpkgs.nixlore.dev>
References: <424117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424117/commits/ef8d81be0469ecee82a5a82a82c86ad6bddaecc3
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: turtton <tiny.idea1859@turtton.net>
---
 pkgs/by-name/ja/jan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index de5603a9e0b8..abe00cd50f38 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "Jan";
-  version = "0.6.4";
+  version = "0.6.5";
   src = fetchurl {
     url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
-    hash = "sha256-bMsJtu43UGJQ/ZyFsqTofym3BhT/mjvcnAV13WTXDSI=";
+    hash = "sha256-0JRaefi8mUGoy63BbPa2C8EE/7/TGSsP1VmmWh7Lsko=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
