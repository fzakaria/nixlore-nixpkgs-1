From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mkenable requires name
Date: Fri, 13 Dec 2024 22:03:25 +0000
Message-ID: <365038.patch.3d9112203798@nixpkgs.nixlore.dev>
In-Reply-To: <365038@nixpkgs.nixlore.dev>
References: <365038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365038/commits/3d911220379884cf5c5187e875f658415e8dffca
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nostr-rs-relay.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nostr-rs-relay.nix b/nixos/modules/services/web-apps/nostr-rs-relay.nix
index 75ed75cb96fd..ffc6564a5716 100644
--- a/nixos/modules/services/web-apps/nostr-rs-relay.nix
+++ b/nixos/modules/services/web-apps/nostr-rs-relay.nix
@@ -21,7 +21,7 @@ let
 in
 {
   options.services.nostr-rs-relay = {
-    enable = lib.mkEnableOption { };
+    enable = lib.mkEnableOption "nostr-rs-relay";
 
     package = lib.mkPackageOption pkgs "nostr-rs-relay" { };
 
