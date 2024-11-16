From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/rss-bridge: adopt
Date: Sat, 16 Nov 2024 17:12:12 +0000
Message-ID: <356516.patch.e12de33ef866@nixpkgs.nixlore.dev>
In-Reply-To: <356516@nixpkgs.nixlore.dev>
References: <356516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356516/commits/e12de33ef866f47c91461b14db375613a814b77e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rss-bridge.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
index f913e481c7be..1912fee7e1db 100644
--- a/nixos/modules/services/web-apps/rss-bridge.nix
+++ b/nixos/modules/services/web-apps/rss-bridge.nix
@@ -194,4 +194,6 @@ in
       };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ quantenzitrone ];
 }
