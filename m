From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/trivial: update oldestSupportedRelease
Date: Tue, 31 Dec 2024 21:15:44 +0000
Message-ID: <369784.patch.2927d4b6babe@nixpkgs.nixlore.dev>
In-Reply-To: <369784@nixpkgs.nixlore.dev>
References: <369784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369784/commits/2927d4b6babe4876b50bfe1036ea1b37552124a4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 0e196018961c..d3ed7d9eda9e 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -416,7 +416,7 @@ in {
   */
   oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2405;
+    2411;
 
   /**
     Whether a feature is supported in all supported releases (at the time of
