From: "lcscosta" <lcscosta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Fixed top-level packages
Date: Fri, 01 Dec 2023 17:43:36 +0000
Message-ID: <271493.patch.96aeebca134c@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493/commits/96aeebca134c7bfa18af4c7bbf7c36a60ddc731e
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be30d8694b1b..69dceec5581d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37738,7 +37738,7 @@ with pkgs;
 
   EmptyEpsilon = callPackage ../games/empty-epsilon { };
 
-  en-croissant = callPackage ../by-name/en/en-croissant { };
+  en-croissant = callPackage ../by-name/en/en-croissant/package.nix { };
 
   endgame-singularity = callPackage ../games/endgame-singularity { };
 
