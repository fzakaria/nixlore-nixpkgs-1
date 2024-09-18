From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/lt/ltex-ls-plus/package.nix
Date: Wed, 18 Sep 2024 06:23:45 +0000
Message-ID: <342724.patch.2038eda32702@nixpkgs.nixlore.dev>
In-Reply-To: <342724@nixpkgs.nixlore.dev>
References: <342724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342724/commits/2038eda32702f9a7d1abd44364217893589ac09d
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/lt/ltex-ls-plus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
index 33863757a9d4..9cdf3b01cd05 100644
--- a/pkgs/by-name/lt/ltex-ls-plus/package.nix
+++ b/pkgs/by-name/lt/ltex-ls-plus/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://ltex-plus.github.io/ltex-plus/";
-    description = "Grammar/Spell Checker Using LanguageTool with Support for LaTeX, Markdown, and Others";
+    description = "Grammar and spell checker using LanguageTool with support for LaTeX, Markdown, and more";
     license = licenses.mpl20;
     maintainers = with maintainers; [ pwoelfel ];
     platforms = jre_headless.meta.platforms;
