From: "Brandon W Maister" <quodlibetor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-instafix: add quodlibetor as maintainer
Date: Wed, 03 Jul 2024 20:43:27 +0000
Message-ID: <324405.patch.008bdd3fc958@nixpkgs.nixlore.dev>
In-Reply-To: <324405@nixpkgs.nixlore.dev>
References: <324405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324405/commits/008bdd3fc9584343a1c2f9061b815ae213bddc89
X-GitHub-Login: quodlibetor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I write git-instafix and I want to be added to the reviewers list when it gets updated in nixpkgs.
---
 pkgs/by-name/gi/git-instafix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-instafix/package.nix b/pkgs/by-name/gi/git-instafix/package.nix
index 74355827f2b4..02bdb77977ee 100644
--- a/pkgs/by-name/gi/git-instafix/package.nix
+++ b/pkgs/by-name/gi/git-instafix/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage {
     mainProgram = "git-instafix";
     homepage = "https://github.com/quodlibetor/git-instafix";
     license = with licenses; [ mit asl20 ];
-    maintainers = with maintainers; [ mightyiam ];
+    maintainers = with maintainers; [ mightyiam quodlibetor ];
     changelog = "https://github.com/quodlibetor/git-instafix/releases/tag/v${version}";
     broken = stdenv.isDarwin;
   };
