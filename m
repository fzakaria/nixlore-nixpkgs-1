From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kew: add matteopacini as darwin maintainer
Date: Sat, 01 Mar 2025 22:59:29 +0000
Message-ID: <386250.patch.9a9f331ee51c@nixpkgs.nixlore.dev>
In-Reply-To: <386250@nixpkgs.nixlore.dev>
References: <386250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386250/commits/9a9f331ee51c0e708131123b86dc35f303cafcd8
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 6302c5d983a5..e3670b7fe1b1 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ravachol/kew";
     platforms = platforms.unix;
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ demine ];
+    maintainers = with maintainers; [ demine matteopacini ];
     mainProgram = "kew";
   };
 }
