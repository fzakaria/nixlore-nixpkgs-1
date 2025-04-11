From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.ouch: 0-unstable-2025-03-29 -> 0-unstable-2025-04-09
Date: Fri, 11 Apr 2025 02:27:44 +0000
Message-ID: <397858.patch.8ffabf0f6ed3@nixpkgs.nixlore.dev>
In-Reply-To: <397858@nixpkgs.nixlore.dev>
References: <397858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397858/commits/8ffabf0f6ed313c4c823d8a01f544d506456bcb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/ouch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
index 2a6fa7c70853..ea9f3bc51893 100644
--- a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "ouch.yazi";
-  version = "0-unstable-2025-03-29";
+  version = "0-unstable-2025-04-09";
 
   src = fetchFromGitHub {
     owner = "ndtoan96";
     repo = "ouch.yazi";
-    rev = "558188d2479d73cafb7ad8fb1bee12b2b59fb607";
-    hash = "sha256-7X8uAiJ8vBXYBXOgyKhVVikOnTBGrdCcXOJemjQNolI=";
+    rev = "73b7842bbccb12f15e1af54b8b06fc88f5efe82d";
+    hash = "sha256-pdnQB9NSqCndqbeJLeSg2og2vBDg5zKx8EKWKVixqTM=";
   };
 
   meta = {
