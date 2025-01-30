From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubo: remove myself as maintainer
Date: Thu, 30 Jan 2025 01:59:28 +0000
Message-ID: <377869.patch.ee9a3cae8e6d@nixpkgs.nixlore.dev>
In-Reply-To: <377869@nixpkgs.nixlore.dev>
References: <377869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377869/commits/ee9a3cae8e6dfed8bc7538a04e5221a080e246bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubo/package.nix b/pkgs/by-name/ku/kubo/package.nix
index 430ed0f318c9..f589a5d59d94 100644
--- a/pkgs/by-name/ku/kubo/package.nix
+++ b/pkgs/by-name/ku/kubo/package.nix
@@ -70,7 +70,6 @@ buildGoModule rec {
     mainProgram = "ipfs";
     maintainers = with maintainers; [
       Luflosi
-      fpletz
     ];
   };
 }
