From: "Jeidnx" <jeidnx@domainhier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-dnsmasq-exporter: unstable-2024-05-06 -> 0.3.0
Date: Tue, 06 Aug 2024 13:10:42 +0000
Message-ID: <332725.patch.f28c071a84ee@nixpkgs.nixlore.dev>
In-Reply-To: <332725@nixpkgs.nixlore.dev>
References: <332725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332725/commits/f28c071a84eebf1f7cdfb0651cf4b3b76d9a268c
X-GitHub-Login: Jeidnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix b/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
index c75a7400da77..0c071a092cfa 100644
--- a/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "dnsmasq_exporter";
-  version = "unstable-2024-05-06";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "dnsmasq_exporter";
-    rev = "03f84edc208fa88e31cf00533db42e7e0c9717ca";
-    hash = "sha256-YFQ4XO3vnj2Ka3D/LS5aG6WX+qOCVTlq5khDxLoQllo=";
+    rev = "v${version}";
+    hash = "sha256-2sOOJWEEseWwozIyZ7oes400rBjlxIrOOtkP3rSNFXo=";
   };
 
   vendorHash = "sha256-oD68TCNJKwjY3iwE/pUosMIMGOhsWj9cHC/+hq3xxI4=";
