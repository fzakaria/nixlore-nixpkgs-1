From: "Mostafa Khaled" <112074172+mostafa-khaled775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltex-ls: set meta.mainProgram to "ltex-ls"
Date: Sun, 05 Jan 2025 07:10:44 +0000
Message-ID: <371071.patch.68b896973f0f@nixpkgs.nixlore.dev>
In-Reply-To: <371071@nixpkgs.nixlore.dev>
References: <371071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371071/commits/68b896973f0f097cd60ad3a6df8fb0e18fd0731d
X-GitHub-Login: m04f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
