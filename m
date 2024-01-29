From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/trivial: bump oldestSupportedRelease to 23.11
Date: Mon, 29 Jan 2024 17:10:37 +0000
Message-ID: <284807.patch.e08ce8d1d12a@nixpkgs.nixlore.dev>
In-Reply-To: <284807@nixpkgs.nixlore.dev>
References: <284807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284807/commits/e08ce8d1d12a30de76768e8b03c2faf74351ad7f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index b2796096e8bc..f27cfb04f074 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -189,7 +189,7 @@ in {
      they take effect as soon as the oldest release reaches end of life. */
   oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2305;
+    2311;
 
   /* Whether a feature is supported in all supported releases (at the time of
      release branch-off, if applicable). See `oldestSupportedRelease`. */
