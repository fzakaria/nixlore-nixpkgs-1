From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] flite: add `meta.mainProgram`
Date: Sat, 08 Jun 2024 21:43:05 +0000
Message-ID: <318370.patch.1e927c9b6843@nixpkgs.nixlore.dev>
In-Reply-To: <318370@nixpkgs.nixlore.dev>
References: <318370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318370/commits/1e927c9b6843303637abfe75eca36581583c7d4b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
index 3c3ad2b636a2..feee1ecff3e0 100644
--- a/pkgs/by-name/fl/flite/package.nix
+++ b/pkgs/by-name/fl/flite/package.nix
@@ -62,5 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://www.festvox.org/flite/";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "flite";
   };
 })
