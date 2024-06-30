From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/trivial: update oldestSupportedRelease
Date: Sun, 30 Jun 2024 20:26:10 +0000
Message-ID: <323657.patch.f136ad960995@nixpkgs.nixlore.dev>
In-Reply-To: <323657@nixpkgs.nixlore.dev>
References: <323657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323657/commits/f136ad9609952fbcc0ff780ecafb6b1ee6e176c4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 20a3ffebbc2b..546aed746d1c 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -379,7 +379,7 @@ in {
   */
   oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2311;
+    2405;
 
   /**
     Whether a feature is supported in all supported releases (at the time of
