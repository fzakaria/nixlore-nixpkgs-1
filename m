From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] Update pkgs/by-name/ta/tacentview/package.nix
Date: Wed, 11 Sep 2024 19:55:57 +0000
Message-ID: <341239.patch.f3dc5f775346@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239/commits/f3dc5f775346a1e8b43da801af13b8ae5a6ad27b
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/ta/tacentview/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
index dc2ebb690f12..69fc778f72fd 100644
--- a/pkgs/by-name/ta/tacentview/package.nix
+++ b/pkgs/by-name/ta/tacentview/package.nix
@@ -65,6 +65,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ PopeRigby ];
     mainProgram = "tacentview";
-    platforms = lib.platforms.all;
+    platforms = with lib.platforms; linux ++ windows;
   };
 }
