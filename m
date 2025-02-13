From: "Mostafa Khaled" <112074172+mostafa-khaled775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltex-ls: set meta.mainProgram to "ltex-ls"
Date: Thu, 13 Feb 2025 17:49:41 +0000
Message-ID: <381823.patch.e281c1735b05@nixpkgs.nixlore.dev>
In-Reply-To: <381823@nixpkgs.nixlore.dev>
References: <381823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381823/commits/e281c1735b055d0c7e8f5dde3783409c382a938b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68b896973f0f097cd60ad3a6df8fb0e18fd0731d)
---
 pkgs/by-name/lt/ltex-ls/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lt/ltex-ls/package.nix b/pkgs/by-name/lt/ltex-ls/package.nix
index 7de384b4776d..4204579818ec 100644
--- a/pkgs/by-name/lt/ltex-ls/package.nix
+++ b/pkgs/by-name/lt/ltex-ls/package.nix
@@ -34,6 +34,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://valentjn.github.io/ltex/";
     description = "LSP language server for LanguageTool";
     license = licenses.mpl20;
+    mainProgram = "ltex-ls";
     maintainers = with maintainers; [ vinnymeller ];
     platforms = jre_headless.meta.platforms;
   };
