From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxmux: fix meta.license
Date: Tue, 28 Nov 2023 13:01:24 +0000
Message-ID: <270635.patch.256f0803c6f1@nixpkgs.nixlore.dev>
In-Reply-To: <270635@nixpkgs.nixlore.dev>
References: <270635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270635/commits/256f0803c6f1251d6523c45484972c229ac8c42c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 301cb47e718ca8099407def782f1d805d3da42fb)
---
 pkgs/by-name/tu/tuxmux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxmux/package.nix b/pkgs/by-name/tu/tuxmux/package.nix
index b5c7eaf0c7b4..871a3b7c4bf2 100644
--- a/pkgs/by-name/tu/tuxmux/package.nix
+++ b/pkgs/by-name/tu/tuxmux/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Tmux session manager";
     homepage = "https://github.com/edeneast/tuxmux";
-    license = licenses.apsl20;
+    license = licenses.asl20;
     maintainers = with maintainers; [ edeneast ];
     mainProgram = "tm";
   };
