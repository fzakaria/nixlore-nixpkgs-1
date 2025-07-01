From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: update oldestSupportedRelease to 2505
Date: Tue, 01 Jul 2025 13:59:44 +0000
Message-ID: <421510.patch.c62f1861276e@nixpkgs.nixlore.dev>
In-Reply-To: <421510@nixpkgs.nixlore.dev>
References: <421510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421510/commits/c62f1861276e3de48ea3fc4089013a0ebc786c1a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.11 is deprecated now
---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 2364002668a9..2dc8516d8ed1 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -409,7 +409,7 @@ in
   */
   oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2411;
+    2505;
 
   /**
     Whether a feature is supported in all supported releases (at the time of
