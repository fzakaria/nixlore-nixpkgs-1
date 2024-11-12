From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miniflux: add adamcstephens as maintainer
Date: Tue, 12 Nov 2024 18:36:15 +0000
Message-ID: <355485.patch.87fcfe9eb7c5@nixpkgs.nixlore.dev>
In-Reply-To: <355485@nixpkgs.nixlore.dev>
References: <355485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355485/commits/87fcfe9eb7c5a5051e2137578d6f59bd31838c4a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49b9f8f39bd52b6291ad5f92cac9fb8759152505)
---
 pkgs/servers/miniflux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index 4228fd55f6cb..62c8e0d593cd 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -32,7 +32,7 @@ buildGoModule rec {
     description = "Minimalist and opinionated feed reader";
     homepage = "https://miniflux.app/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ rvolosatovs benpye emilylange ];
+    maintainers = with maintainers; [ rvolosatovs benpye emilylange adamcstephens ];
     mainProgram = "miniflux";
   };
 }
