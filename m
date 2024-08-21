From: "Underknowledge" <20793849+Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] Trial and error nixpkgs-check-by-name { };
Date: Wed, 21 Aug 2024 12:50:24 +0000
Message-ID: <336321.patch.7f9ce18b5caa@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/7f9ce18b5caa33af5bbc5de37b3c0823dc490678
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27f853b70550..5a1a48d1d0ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25736,7 +25736,7 @@ with pkgs;
   prometheus-process-exporter = callPackage ../servers/monitoring/prometheus/process-exporter.nix { };
   prometheus-pushgateway = callPackage ../servers/monitoring/prometheus/pushgateway.nix { };
   prometheus-pve-exporter = callPackage ../servers/monitoring/prometheus/pve-exporter.nix { };
-  prometheus-redfish-exporter = callPackage ../by-name/pr/prometheus-redfish-exporter/package.nix { ... };
+  prometheus-redfish-exporter = callPackage ../by-name/pr/prometheus-redfish-exporter/package.nix { };
   prometheus-redis-exporter = callPackage ../servers/monitoring/prometheus/redis-exporter.nix { };
   prometheus-rabbitmq-exporter = callPackage ../servers/monitoring/prometheus/rabbitmq-exporter.nix { };
   prometheus-rtl_433-exporter = callPackage ../servers/monitoring/prometheus/rtl_433-exporter.nix { };
