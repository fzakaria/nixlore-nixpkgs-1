From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t-rex: broken with rust 1.80, won't be fixed upstream
Date: Fri, 29 Nov 2024 21:16:22 +0000
Message-ID: <360233.patch.98c5ff6a4e65@nixpkgs.nixlore.dev>
In-Reply-To: <360233@nixpkgs.nixlore.dev>
References: <360233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360233/commits/98c5ff6a4e651d7a1b4f6737a98f1d7fe76ab30c
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t-/t-rex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/t-/t-rex/package.nix b/pkgs/by-name/t-/t-rex/package.nix
index 7c92e49182dd..60d44e0247a8 100644
--- a/pkgs/by-name/t-/t-rex/package.nix
+++ b/pkgs/by-name/t-/t-rex/package.nix
@@ -26,5 +26,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = teams.geospatial.members;
     mainProgram = "t_rex";
     platforms = platforms.unix;
+    broken = true; # see https://github.com/t-rex-tileserver/t-rex/issues/320
   };
 }
