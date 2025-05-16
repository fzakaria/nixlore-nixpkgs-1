From: "uncenter" <uncenter@uncenter.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsv: remove uncenter from maintainers
Date: Fri, 16 May 2025 14:18:16 +0000
Message-ID: <407638.patch.b8c415e300e4@nixpkgs.nixlore.dev>
In-Reply-To: <407638@nixpkgs.nixlore.dev>
References: <407638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407638/commits/b8c415e300e4f4432d20b8ef60f526f065fe69b1
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsv/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
index 72a4cec72e4e..ee71ee3cd512 100644
--- a/pkgs/by-name/qs/qsv/package.nix
+++ b/pkgs/by-name/qs/qsv/package.nix
@@ -72,7 +72,6 @@ rustPlatform.buildRustPackage {
     ];
     maintainers = with lib.maintainers; [
       detroyejr
-      uncenter
     ];
   };
 }
