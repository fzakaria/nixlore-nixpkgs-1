From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] difftastic: add defelo as maintainer
Date: Tue, 11 Feb 2025 17:57:45 +0000
Message-ID: <381237.patch.146f02f7fb86@nixpkgs.nixlore.dev>
In-Reply-To: <381237@nixpkgs.nixlore.dev>
References: <381237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381237/commits/146f02f7fb865adbda0190af5d6a7419259cc5e5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defelo requested to be added as a maintainer in code review.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/di/difftastic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index 3aa35e2a39e5..1bdc604a48de 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage rec {
       ethancedwards8
       figsoda
       matthiasbeyer
+      defelo
     ];
     mainProgram = "difft";
   };
