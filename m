From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kew: add matteopacini as maintainer
Date: Thu, 06 Feb 2025 10:20:36 +0000
Message-ID: <379799.patch.2e897c8836fc@nixpkgs.nixlore.dev>
In-Reply-To: <379799@nixpkgs.nixlore.dev>
References: <379799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379799/commits/2e897c8836fc890c19e2ae1177837ab2fc857723
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index b59875d5f1eb..9a582ffd7601 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ravachol/kew";
     platforms = platforms.unix;
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ demine ];
+    maintainers = with maintainers; [
+      demine
+      matteopacini
+    ];
     mainProgram = "kew";
   };
 }
