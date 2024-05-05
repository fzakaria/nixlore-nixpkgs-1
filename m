From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-unbound-exporter: 0.4.5 -> 0.4.6
Date: Sun, 05 May 2024 14:00:38 +0000
Message-ID: <309276.patch.6dffa9ed6cff@nixpkgs.nixlore.dev>
In-Reply-To: <309276@nixpkgs.nixlore.dev>
References: <309276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309276/commits/6dffa9ed6cff6c309480c71f0c6199e488d9934b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/letsencrypt/unbound_exporter/releases/tag/v0.4.6
---
 pkgs/servers/monitoring/prometheus/unbound-exporter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/unbound-exporter.nix b/pkgs/servers/monitoring/prometheus/unbound-exporter.nix
index 5237abe6148a..649009184498 100644
--- a/pkgs/servers/monitoring/prometheus/unbound-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/unbound-exporter.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.4.5";
+  version = "0.4.6";
 in
 buildGoModule {
   pname = "unbound_exporter";
