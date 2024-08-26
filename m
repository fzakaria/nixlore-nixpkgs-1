From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pplatex: remove srgom
Date: Mon, 26 Aug 2024 00:36:29 +0000
Message-ID: <337369.patch.babaa7f72f1a@nixpkgs.nixlore.dev>
In-Reply-To: <337369@nixpkgs.nixlore.dev>
References: <337369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337369/commits/babaa7f72f1a3f3edb217473c5d4db7c17bba831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srgom is inactive.
---
 pkgs/tools/typesetting/tex/pplatex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
index 367daa9450fc..7bd1e4d0eb1e 100644
--- a/pkgs/tools/typesetting/tex/pplatex/default.nix
+++ b/pkgs/tools/typesetting/tex/pplatex/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "pplatex";
     homepage = "https://github.com/stefanhepp/pplatex";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.srgom maintainers.doronbehar ];
+    maintainers = [ maintainers.doronbehar ];
     platforms = platforms.unix;
   };
 })
