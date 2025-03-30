From: "qvalentin" <36446499+qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] Apply suggestions from code review
Date: Sun, 30 Mar 2025 14:08:34 +0000
Message-ID: <394621.patch.87d7b97f5b2e@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/87d7b97f5b2e7796b98b07a5e4e954898d56d35b
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/spliit: remove options

Co-authored-by: dotlambda <github@dotlambda.de>
---
 nixos/modules/services/web-apps/spliit.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
index f10d68cc6bc2..b5c20f7440d3 100644
--- a/nixos/modules/services/web-apps/spliit.nix
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -52,7 +52,7 @@ in
       description = "Domain on which nginx will serve Spliit";
     };
 
-    secretFile = mkOption {
+    environmentFile = mkOption {
       type = types.nullOr types.path;
       default = null;
       description = ''
@@ -71,7 +71,7 @@ in
         ]));
       default = { };
       description = ''
-        Environment variables settings for spliit.
+        Environment variables settings for spliit. See <https://github.com/spliit-app/spliit?tab=readme-ov-file#opt-in-features> for the possible options.
         Secrets should use `secretFile` option instead.
       '';
       example = {
