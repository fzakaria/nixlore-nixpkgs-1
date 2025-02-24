From: "Kaeeraa" <kaeeraa@nebula-nook.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ayugram-desktop: add kaeeraa and s0me1newithhand7s to maintainers
Date: Mon, 24 Feb 2025 20:54:34 +0000
Message-ID: <384864.patch.d5a896024c90@nixpkgs.nixlore.dev>
In-Reply-To: <384864@nixpkgs.nixlore.dev>
References: <384864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384864/commits/d5a896024c9087cfa070637ed5da447d698302e9
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index 44d94cff8808..d48e1142458e 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -31,7 +31,10 @@ telegram-desktop.override {
         '';
         homepage = "https://github.com/AyuGram/AyuGramDesktop";
         changelog = "https://github.com/AyuGram/AyuGramDesktop/releases/tag/v${finalAttrs.version}";
-        maintainers = with lib.maintainers; [ ];
+        maintainers = with lib.maintainers; [
+          kaeeraa
+          s0me1newithhand7s
+        ];
       };
     }
   );
