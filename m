From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-graph: Add matthiasbeyer as maintainer
Date: Sat, 30 Nov 2024 05:32:57 +0000
Message-ID: <360308.patch.c717f7aa570c@nixpkgs.nixlore.dev>
In-Reply-To: <360308@nixpkgs.nixlore.dev>
References: <360308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360308/commits/c717f7aa570c2bb0617226a9065b079c93f54d89
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
(cherry picked from commit d1fc66799f00ac2143235426db3a446edd4ffdd9)
---
 pkgs/by-name/gi/git-graph/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index 67a4a0305db9..3cfda78c3af1 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/mlange-42/git-graph";
     license = licenses.mit;
     broken = stdenv.hostPlatform.isDarwin;
-    maintainers = with maintainers; [ cafkafk ];
+    maintainers = with maintainers; [ cafkafk matthiasbeyer ];
     mainProgram = "git-graph";
   };
 }
