From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-dnsmasq-exporter: unstable-2024-05-06 -> 0.3.0
Date: Mon, 09 Sep 2024 17:18:50 +0000
Message-ID: <340823.patch.dfc5b88a80f0@nixpkgs.nixlore.dev>
In-Reply-To: <340823@nixpkgs.nixlore.dev>
References: <340823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340823/commits/dfc5b88a80f0af3bdec0ec966ebc0a40b89d0df6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7c26eecfdf9495e35eb2478234db41fbc6b02b3)
---
 pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix b/pkgs/servers/monitoring/prometheus/dnsmasq-exporter.nix
index f891fdaeb856..d037b149b0ce 100644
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
