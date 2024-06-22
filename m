From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] replace repo name variable with a string literal
Date: Sat, 22 Jun 2024 12:12:19 +0000
Message-ID: <321747.patch.1eb18c3715ed@nixpkgs.nixlore.dev>
In-Reply-To: <321747@nixpkgs.nixlore.dev>
References: <321747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321747/commits/1eb18c3715ed21581413e6733f740e88639bf1ea
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

saw nixpkgs maintainer suggest someone who wanted to contribute to
nixpkgs do this so I decided to learn from their mistakes.
---
 pkgs/by-name/ea/ear2ctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/ear2ctl/package.nix b/pkgs/by-name/ea/ear2ctl/package.nix
index fdf547377ecb..c87217fcb377 100644
--- a/pkgs/by-name/ea/ear2ctl/package.nix
+++ b/pkgs/by-name/ea/ear2ctl/package.nix
@@ -6,7 +6,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitLab {
     owner = "bharadwaj-raju";
-    repo = pname;
+    repo = "ear2ctl";
     rev = version;
     hash = "sha256-xaxl4opLMw9KEDpmNcgR1fBGUqO4BP5a/U52Kz+GAvc=";
   };
