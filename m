From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] element-web: 1.11.91 -> 1.11.95
Date: Thu, 20 Mar 2025 15:15:54 +0000
Message-ID: <391586.patch.b826fda57191@nixpkgs.nixlore.dev>
In-Reply-To: <391586@nixpkgs.nixlore.dev>
References: <391586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391586/commits/b826fda57191bf21cc82f692cdff407b753e34b8
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
   - https://github.com/element-hq/element-web/releases/tag/v1.11.92
   - https://github.com/element-hq/element-web/releases/tag/v1.11.93
   - https://github.com/element-hq/element-web/releases/tag/v1.11.94
   - https://github.com/element-hq/element-web/releases/tag/v1.11.95
Full Changelog: https://github.com/element-hq/element-web/compare/v1.11.91...v1.11.95

Notable changes:
  - Device dehydration support on 'Set up recovery key' page
  - Render invite rejection reasons

(cherry picked from commit 2656b89baa4257008ac0cd992488f8eb414dd873)
---
 pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
index 75bc7666939a..67b77bbbe0c8 100644
--- a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.91";
+  "version" = "1.11.95";
   "hashes" = {
-    "webSrcHash" = "sha256-kdjkmVkoJuV3SBFkVQr4IAi69mAs8V5i3qFOd66BP2s=";
-    "webYarnHash" = "sha256-in7qiGIXP+Ki820RB/uB2st2FIwrxjqYpdOmmLI6RSM=";
+    "webSrcHash" = "sha256-JS+lwPRj4Fb+UZNATS7IFMfytqRou+aIpjDVjI+iqao=";
+    "webYarnHash" = "sha256-Aw0wDGE0WbI975y+J2FVxlDrHcPeBDkHiD/7W8eTf1E=";
   };
 }
