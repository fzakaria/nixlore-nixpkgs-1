From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] tone: add myself as maintainer
Date: Tue, 17 Dec 2024 18:25:19 +0000
Message-ID: <365959.patch.f537f344998b@nixpkgs.nixlore.dev>
In-Reply-To: <365959@nixpkgs.nixlore.dev>
References: <365959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365959/commits/f537f344998b511bbcadc1bd4f8eceed3cc51280
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 152ca0510ef9bbd13413b399d121014a32d2011d)
---
 pkgs/by-name/to/tone/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
index 635ace738c31..aa99542d139a 100644
--- a/pkgs/by-name/to/tone/package.nix
+++ b/pkgs/by-name/to/tone/package.nix
@@ -40,7 +40,7 @@ buildDotnetModule rec {
     description = "Cross platform utility to dump and modify audio metadata for a wide variety of formats";
     changelog = "https://github.com/sandreas/tone/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jvanbruegge ];
+    maintainers = with lib.maintainers; [ jvanbruegge jwillikers ];
     platforms = with lib.platforms; linux ++ darwin ++ windows;
     mainProgram = "tone";
   };
