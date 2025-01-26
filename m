From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prrte: enable for darwin
Date: Sun, 26 Jan 2025 16:37:07 +0000
Message-ID: <377032.patch.5727d2bfda3d@nixpkgs.nixlore.dev>
In-Reply-To: <377032@nixpkgs.nixlore.dev>
References: <377032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377032/commits/5727d2bfda3db3c303f3f885aa6c1bd0430d7e3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds just fine on darwin and wasn't broken

(cherry picked from commit 1e27420d4e762e0d43a8412b280e71afb1821263)
---
 pkgs/by-name/pr/prrte/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
index 980b4d889d43..1deb96f3a6c7 100644
--- a/pkgs/by-name/pr/prrte/package.nix
+++ b/pkgs/by-name/pr/prrte/package.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
     homepage = "https://docs.prrte.org/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ markuskowa ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
