From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/rss-bridge: adopt
Date: Mon, 03 Feb 2025 21:27:16 +0000
Message-ID: <379189.patch.05d63a6bd538@nixpkgs.nixlore.dev>
In-Reply-To: <379189@nixpkgs.nixlore.dev>
References: <379189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379189/commits/05d63a6bd538e5c28d76dfaa0ad466455801f061
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rss-bridge.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
index 0f91c6d6c4b0..3e0ff0207f63 100644
--- a/nixos/modules/services/web-apps/rss-bridge.nix
+++ b/nixos/modules/services/web-apps/rss-bridge.nix
@@ -192,4 +192,6 @@ in
       };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ quantenzitrone ];
 }
