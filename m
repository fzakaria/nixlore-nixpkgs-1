From: "Talleyrand-34" <talleyrand-34@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/quark: added talleyrand34 as maintainer
Date: Mon, 01 Apr 2024 11:21:40 +0000
Message-ID: <300662.patch.78d36d97f1d8@nixpkgs.nixlore.dev>
In-Reply-To: <300662@nixpkgs.nixlore.dev>
References: <300662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300662/commits/78d36d97f1d8159d5f6c15de0018a88aaeb503fe
X-GitHub-Login: Talleyrand-34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/quark.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/quark.nix b/nixos/modules/services/misc/quark.nix
index d77490d9d3c8..1125be85dc65 100644
--- a/nixos/modules/services/misc/quark.nix
+++ b/nixos/modules/services/misc/quark.nix
@@ -93,4 +93,8 @@ in
     networking.firewall.allowedTCPPorts =
       lib.optional (cfg.enable && cfg.openFirewall) cfg.port;
   };
+
+  meta = {
+    maintainers = with lib.maintainers; [ talleyrand34 ];
+  };
 }
