From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] miniflux: add emilylange as maintainer
Date: Mon, 18 Dec 2023 02:58:54 +0000
Message-ID: <275116.patch.78864ce92c32@nixpkgs.nixlore.dev>
In-Reply-To: <275116@nixpkgs.nixlore.dev>
References: <275116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275116/commits/78864ce92c3238696b3158dc6e55aac86ac2d781
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 233526c09af3f10f29e1951574e46a11a2625d2c)
---
 pkgs/servers/miniflux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index c1cc8e7318b9..0851b489ba80 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -35,7 +35,7 @@ in buildGo121Module {
     description = "Minimalist and opinionated feed reader";
     homepage = "https://miniflux.app/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ rvolosatovs benpye ];
+    maintainers = with maintainers; [ rvolosatovs benpye emilylange ];
     mainProgram = "miniflux";
   };
 }
