From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t-rex: broken with rust 1.80, won't be fixed upstream
Date: Mon, 02 Dec 2024 05:13:41 +0000
Message-ID: <360974.patch.7631c88a6f60@nixpkgs.nixlore.dev>
In-Reply-To: <360974@nixpkgs.nixlore.dev>
References: <360974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360974/commits/7631c88a6f60ed538f169f9422fbecf3cea49797
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5416c7b9a0d5680532b93ab8d8fc23e8fb76ead9)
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
