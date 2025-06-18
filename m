From: "jack rosenberg" <56937175+jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wastebin: update default POST size to match upstream
Date: Wed, 18 Jun 2025 09:24:16 +0000
Message-ID: <417788.patch.5034dd73846b@nixpkgs.nixlore.dev>
In-Reply-To: <417788@nixpkgs.nixlore.dev>
References: <417788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417788/commits/5034dd73846be1264d9f44114da5b6a88494e2fc
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/wastebin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/wastebin.nix b/nixos/modules/services/misc/wastebin.nix
index 499b071e4f3e..c24067a50d03 100644
--- a/nixos/modules/services/misc/wastebin.nix
+++ b/nixos/modules/services/misc/wastebin.nix
@@ -107,7 +107,7 @@ in
           };
 
           WASTEBIN_MAX_BODY_SIZE = mkOption {
-            default = 1024;
+            default = 1048576;
             type = types.int;
             description = "Number of bytes to accept for POST requests";
           };
