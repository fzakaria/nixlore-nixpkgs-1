From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana-loki,promtail: 2.9.7 -> 2.9.8
Date: Mon, 06 May 2024 16:43:12 +0000
Message-ID: <309600.patch.32aaa8d48c4d@nixpkgs.nixlore.dev>
In-Reply-To: <309600@nixpkgs.nixlore.dev>
References: <309600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309600/commits/32aaa8d48c4df191fa54560a39f5fc5195e2c805
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/loki/releases/tag/v2.9.8

diff: https://github.com/grafana/loki/compare/v2.9.7...2.9.8
---
 pkgs/servers/monitoring/loki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index 7af00a0aa0b1..2ad509b675bf 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -8,14 +8,14 @@
 }:
 
 buildGoModule rec {
-  version = "2.9.7";
+  version = "2.9.8";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-6FCO9FvhWhQzPYLSPU2Zv5Zgw+I0VE6AmAZb9WZohYI=";
+    hash = "sha256-pS5tS1iBsKSAVaA9DuhnTJOrC0TmWXmOiepvPICBXRU=";
   };
 
   vendorHash = null;
