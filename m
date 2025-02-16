From: "Christian Stoitner" <Christian.Stoitner@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd-dispatcher: added missing enum value "enslaved" to option "onState"
Date: Sun, 16 Feb 2025 14:14:04 +0000
Message-ID: <382574.patch.224f7fc47810@nixpkgs.nixlore.dev>
In-Reply-To: <382574@nixpkgs.nixlore.dev>
References: <382574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382574/commits/224f7fc47810fcf69cdcef021f06ece75110c12b
X-GitHub-Login: cstoitner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkd-dispatcher.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
index 49d5cd545656..22c1600cccbe 100644
--- a/nixos/modules/services/networking/networkd-dispatcher.nix
+++ b/nixos/modules/services/networking/networkd-dispatcher.nix
@@ -58,6 +58,7 @@ in
                     "degraded"
                     "configuring"
                     "configured"
+                    "enslaved"
                   ]
                 );
                 default = null;
