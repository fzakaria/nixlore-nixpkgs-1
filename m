From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/opensearch: Fix network.host option description
Date: Fri, 02 Feb 2024 16:58:54 +0000
Message-ID: <285840.patch.0affcca605cc@nixpkgs.nixlore.dev>
In-Reply-To: <285840@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840/commits/0affcca605cc8858c688671aeaa68e1de15a9bf2
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/opensearch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
index 3c054b6d7caa..56115e791454 100644
--- a/nixos/modules/services/search/opensearch.nix
+++ b/nixos/modules/services/search/opensearch.nix
@@ -37,7 +37,7 @@ in
           type = lib.types.str;
           default = "127.0.0.1";
           description = lib.mdDoc ''
-            Which port this service should listen on.
+            Which address this service should listen on.
           '';
         };
 
