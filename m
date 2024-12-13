From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add jb55 as maintainer
Date: Fri, 13 Dec 2024 22:03:23 +0000
Message-ID: <365038.patch.2f3020a3d183@nixpkgs.nixlore.dev>
In-Reply-To: <365038@nixpkgs.nixlore.dev>
References: <365038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365038/commits/2f3020a3d183761c768358ea9bcb7a5c2c5a2a32
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nostr-rs-relay.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nostr-rs-relay.nix b/nixos/modules/services/web-apps/nostr-rs-relay.nix
index 43266d62b613..a4234eaad191 100644
--- a/nixos/modules/services/web-apps/nostr-rs-relay.nix
+++ b/nixos/modules/services/web-apps/nostr-rs-relay.nix
@@ -93,5 +93,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ felixzieger ];
+  meta.maintainers = with lib.maintainers; [
+    felixzieger
+    jb55
+  ];
 }
