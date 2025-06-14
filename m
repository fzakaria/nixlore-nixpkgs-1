From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] merge
Date: Sat, 14 Jun 2025 02:01:18 +0000
Message-ID: <416571.patch.546fd2fbdeb5@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/546fd2fbdeb566d140df087eea6a6a3ff3c7aaef
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/proxy-ns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 3ae90dbfb12e..f92d8b2225b8 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -18,7 +18,7 @@ in
     settings = lib.mkOption {
       type = (with lib.types; nullOr (attrsOf unspecified));
       description = ''
-        The configuration object.
+        The default setting.
 
         See <https://github.com/OkamiW/proxy-ns>.
       '';
