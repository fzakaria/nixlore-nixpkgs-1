From: "Mateus Alves" <98139059+redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Update pkgs/by-name/sc/scalar/package.nix
Date: Sun, 04 May 2025 23:25:20 +0000
Message-ID: <404242.patch.df467e496288@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/df467e4962884157447dc3c81d4d8e431284a4e1
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/sc/scalar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 4b0822e75c09..84835a7604ad 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     homepage = "https://scalar.com";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    mainProgram = pname;
+    mainProgram = "scalar";
     maintainers = with lib.maintainers; [ redyf ];
   };
 }
