From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miniflux: add adamcstephens as maintainer
Date: Tue, 12 Nov 2024 15:17:55 +0000
Message-ID: <355453.patch.49b9f8f39bd5@nixpkgs.nixlore.dev>
In-Reply-To: <355453@nixpkgs.nixlore.dev>
References: <355453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355453/commits/49b9f8f39bd52b6291ad5f92cac9fb8759152505
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniflux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
index 457c22e7d243..74b79f27c972 100644
--- a/pkgs/by-name/mi/miniflux/package.nix
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
     description = "Minimalist and opinionated feed reader";
     homepage = "https://miniflux.app/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ rvolosatovs benpye emilylange ];
+    maintainers = with maintainers; [ rvolosatovs benpye emilylange adamcstephens ];
     mainProgram = "miniflux";
   };
 }
