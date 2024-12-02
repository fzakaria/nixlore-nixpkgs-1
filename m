From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/53] nixos/services.mtprotoproxy: fmt
Date: Mon, 02 Dec 2024 23:41:24 +0000
Message-ID: <361256.patch.1eca835a66ff@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/1eca835a66ff89b1905202aee88ef8a9fcaba0ff
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mtprotoproxy.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mtprotoproxy.nix b/nixos/modules/services/networking/mtprotoproxy.nix
index 8d19ff708012..550dc6b21729 100644
--- a/nixos/modules/services/networking/mtprotoproxy.nix
+++ b/nixos/modules/services/networking/mtprotoproxy.nix
@@ -35,7 +35,9 @@ let
       throw "Invalid option type";
 
   configFile = pkgs.writeText "config.py" (
-    lib.concatStringsSep "\n" (lib.mapAttrsToList (name: opt: "${name} = ${convertOption opt}") configOpts)
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (name: opt: "${name} = ${convertOption opt}") configOpts
+    )
   );
 
 in
