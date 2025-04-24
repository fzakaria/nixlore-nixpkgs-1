From: "Masum Reza" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-container-registry: fix teams
Date: Thu, 24 Apr 2025 08:07:59 +0000
Message-ID: <401350.patch.08a0cc126a24@nixpkgs.nixlore.dev>
In-Reply-To: <401350@nixpkgs.nixlore.dev>
References: <401350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401350/commits/08a0cc126a240928699f06690260896e604403a8
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index 9ee4edf464ad..4cc43cf11a7f 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "GitLab Docker toolset to pack, ship, store, and deliver content";
     license = licenses.asl20;
-    teams = with teams; [ gitlab cyberius ];
+    teams = with teams; [ gitlab cyberus ];
     platforms = platforms.unix;
   };
 }
