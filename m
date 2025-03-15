From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-container-registry: add leona to maintainers
Date: Sat, 15 Mar 2025 13:12:41 +0000
Message-ID: <390130.patch.952560f0d94e@nixpkgs.nixlore.dev>
In-Reply-To: <390130@nixpkgs.nixlore.dev>
References: <390130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390130/commits/952560f0d94e929903f87f148470587d070e456b
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index cab536269c08..efe4da45dfb0 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -29,7 +29,13 @@ buildGoModule rec {
   meta = with lib; {
     description = "GitLab Docker toolset to pack, ship, store, and deliver content";
     license = licenses.asl20;
-    maintainers = with maintainers; [ yayayayaka ] ++ teams.cyberus.members;
+    maintainers =
+      with maintainers;
+      [
+        leona
+        yayayayaka
+      ]
+      ++ teams.cyberus.members;
     platforms = platforms.unix;
   };
 }
