From: "Ben Kaylor" <41012641+KaylorBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Update all-packages.nix
Date: Sun, 03 Mar 2024 04:01:51 +0000
Message-ID: <292946.patch.eed5ce626e1b@nixpkgs.nixlore.dev>
In-Reply-To: <292946@nixpkgs.nixlore.dev>
References: <292946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292946/commits/eed5ce626e1b760b2d58fa22f6a1b41ae6b4355c
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0a5ba919e45..689a49324583 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36953,8 +36953,6 @@ with pkgs;
 
   ezquake = callPackage ../games/ezquake { };
 
-  fflogs = callPackage ../games/fflogs { };
-
   freedroid = callPackage ../games/freedroid { };
 
   freedroidrpg = callPackage ../games/freedroidrpg { };
