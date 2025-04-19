From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] coredns: add djds as maintainer
Date: Sat, 19 Apr 2025 16:04:53 +0000
Message-ID: <400104.patch.a2175eda62da@nixpkgs.nixlore.dev>
In-Reply-To: <400104@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104/commits/a2175eda62daa9aebe042f04742c0833db4c8e2f
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 25fcdf77075e..f2c7e0986f7c 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -110,9 +110,10 @@ buildGoModule (finalAttrs: {
     mainProgram = "coredns";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      rushmorem
-      rtreffer
       deltaevo
+      djds
+      rtreffer
+      rushmorem
     ];
   };
 })
