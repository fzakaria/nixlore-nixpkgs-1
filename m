From: "Jonas Peterburs" <j.peterburs@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jackbox-utility: 1.3.7+1 -> 1.3.7+2
Date: Wed, 10 Apr 2024 20:15:28 +0000
Message-ID: <303197.patch.62216206e36a@nixpkgs.nixlore.dev>
In-Reply-To: <303197@nixpkgs.nixlore.dev>
References: <303197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303197/commits/62216206e36adac252600109033c1479d3090ccd
X-GitHub-Login: jpeterburs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JackboxUtility/JackboxUtility/compare/1.3.7+1...1.3.7+2
Changelog: https://github.com/JackboxUtility/JackboxUtility/releases/tag/1.3.7%2B2
---
 pkgs/by-name/ja/jackbox-utility/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jackbox-utility/package.nix b/pkgs/by-name/ja/jackbox-utility/package.nix
index 8b3ac713201a..ca8841c8c8e5 100644
--- a/pkgs/by-name/ja/jackbox-utility/package.nix
+++ b/pkgs/by-name/ja/jackbox-utility/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "jackbox-utility";
-  version = "1.3.7+1";
+  version = "1.3.7+2";
 
   src = fetchurl {
     url = "https://github.com/JackboxUtility/JackboxUtility/releases/download/${version}/JackboxUtility_Linux.zip";
-    hash = "sha256-fPLcbVqZ5rXkYRmBsOacwuJaIK47/JZMqsJRQTTsZRM=";
+    hash = "sha256-Eygy8gIOlD1gLXDtyqGmE6sLM0WLkureZIO43DmWf38=";
   };
 
   dontUnpack = true;
