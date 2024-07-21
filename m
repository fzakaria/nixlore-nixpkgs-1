From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-v2ray-exporter: remove jqqqqqqqqqq from meta.maintainers
Date: Sun, 21 Jul 2024 22:45:51 +0000
Message-ID: <329009.patch.575cf4b77f40@nixpkgs.nixlore.dev>
In-Reply-To: <329009@nixpkgs.nixlore.dev>
References: <329009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329009/commits/575cf4b77f40c5d193e3c6453e107b80dc9273c8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey is not active from at least two years.
---
 pkgs/servers/monitoring/prometheus/v2ray-exporter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix b/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix
index 0cb3dc77162b..0d5afa432a4e 100644
--- a/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/v2ray-exporter.nix
@@ -18,6 +18,6 @@ buildGoModule rec {
     mainProgram = "v2ray-exporter";
     homepage = "https://github.com/wi1dcard/v2ray-exporter";
     license = licenses.mit;
-    maintainers = with maintainers; [ jqqqqqqqqqq ];
+    maintainers = with maintainers; [ ];
   };
 }
