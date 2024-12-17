From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] tone: update meta.platforms to be correct
Date: Tue, 17 Dec 2024 18:25:18 +0000
Message-ID: <365959.patch.89962c2910fb@nixpkgs.nixlore.dev>
In-Reply-To: <365959@nixpkgs.nixlore.dev>
References: <365959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365959/commits/89962c2910fbd1d639dbb65aadb83decba7fe634
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64ec0abc4a52900f7a35f27cff3c77b45e9b3797)
---
 pkgs/by-name/to/tone/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
index 708595602bb9..635ace738c31 100644
--- a/pkgs/by-name/to/tone/package.nix
+++ b/pkgs/by-name/to/tone/package.nix
@@ -41,7 +41,7 @@ buildDotnetModule rec {
     changelog = "https://github.com/sandreas/tone/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jvanbruegge ];
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
     mainProgram = "tone";
   };
 }
