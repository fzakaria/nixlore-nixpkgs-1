From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macshot: 4.1.2 -> 4.4.0
Date: Fri, 11 Dec 2026 19:56:56 +0000
Message-ID: <600988.patch.84f5584df803@nixpkgs.nixlore.dev>
In-Reply-To: <600988@nixpkgs.nixlore.dev>
References: <600988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600988/commits/84f5584df8033411aa8ce807e33ffb50c88e21e1
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sw33tLie/macshot/compare/v4.1.2...v4.4.0

Changelog: https://github.com/sw33tLie/macshot/blob/v4.4.0/CHANGELOG.md
---
 pkgs/by-name/ma/macshot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/macshot/package.nix b/pkgs/by-name/ma/macshot/package.nix
index 30bd9961fa42..58332214fd10 100644
--- a/pkgs/by-name/ma/macshot/package.nix
+++ b/pkgs/by-name/ma/macshot/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "macshot";
-  version = "4.1.2";
+  version = "4.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/sw33tLie/macshot/releases/download/v${finalAttrs.version}/MacShot.dmg";
-    hash = "sha256-5o8l6MvGs58zSPKaR4RQZ2UgWsqcQRaRUsd8cS62VVg=";
+    hash = "sha256-BSYvQVmAMdslbSfm77MFJpK3e8eGcLhVTyhiWMuReDU=";
   };
 
   sourceRoot = ".";
