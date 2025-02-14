From: "poly" <84731064+poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: correct syntax
Date: Fri, 14 Feb 2025 19:31:38 +0000
Message-ID: <382124.patch.d08a5dbf4269@nixpkgs.nixlore.dev>
In-Reply-To: <382124@nixpkgs.nixlore.dev>
References: <382124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382124/commits/d08a5dbf426997e1236a7a512a7d68f4dc7d5547
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5a29ab4cbe6d..50579a44a998 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18607,7 +18607,7 @@
     name = "Paul Hendry";
   };
   polybit = {
-    github: "poly2it";
+    github = "poly2it";
     githubId = 84731064;
   };
   polygon = {
