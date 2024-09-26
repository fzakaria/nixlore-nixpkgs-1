From: "Caique Figueiredo" <caiquefig95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] asm-lsp: add CaiqueFigueiredo to maintainers
Date: Thu, 26 Sep 2024 02:27:02 +0000
Message-ID: <344556.patch.da26765f7ae7@nixpkgs.nixlore.dev>
In-Reply-To: <344556@nixpkgs.nixlore.dev>
References: <344556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344556/commits/da26765f7ae79bbad1049607d20993f6cecd6f8d
X-GitHub-Login: caiquefigueiredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asm-lsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
index b323424bbf6e..86b9ad96d142 100644
--- a/pkgs/by-name/as/asm-lsp/package.nix
+++ b/pkgs/by-name/as/asm-lsp/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage {
     description = "Language server for NASM/GAS/GO Assembly";
     homepage = "https://github.com/bergercookie/asm-lsp";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ NotAShelf ];
+    maintainers = with lib.maintainers; [ NotAShelf CaiqueFigueiredo ];
     mainProgram = "asm-lsp";
     platforms = lib.platforms.unix;
   };
