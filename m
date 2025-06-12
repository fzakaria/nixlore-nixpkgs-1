From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] coredns: add djds as maintainer
Date: Thu, 12 Jun 2025 00:52:28 +0000
Message-ID: <416006.patch.a0dffa6bd109@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006/commits/a0dffa6bd109fca2606247722b56b890687c21e1
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 253889413dc0..e7aa030d1970 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -131,9 +131,10 @@ buildGoModule (finalAttrs: {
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
